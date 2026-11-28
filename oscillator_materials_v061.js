/* Original wavetable/material manager. Copyright 2026 Bryan Abdul Collins. MIT.
 * Legacy Max js / ES5. Derived mip tables are regenerated, never serialized.
 * No audio processing runs in this script; jobs yield between table frames.
 */
autowatch = 1;
inlets = 1;
outlets = 3;
var host = this;
var parentId = String(jsarguments.length > 1 ? jsarguments[1] : '0');
var assets = new Global('dualosc_assets_' + parentId);
var N = 2048, MAX_FRAMES = 32, MIPS = 11, PARTIALS = 32, SPECTRA = 16;
var FORMAT = 'dual-oscillator-materials/1';
var MAX_STATE_CHARS = 8000000;
var MAX_AUDIO_FRAMES = 1920000;
var mipLimits = [1023,512,256,128,64,32,16,8,4,2,1];
var selectedSide = 0, selectedFrame = 0, selectedPartial = 0;
var generation = 0, sourceSerial = 0, jobTask = null, timeoutTask = null;
var pendingRead = null, operation = null, recording = null, alive = true, initialized = false;
var decoderQuarantine = {table:false,source:false};
var sessionStamp = new Date().getTime().toString(36);
var audioCache = {}, buffers = {}, captureCounters = [0,0];
var material = null;
var uxSerial = Number(assets.ux_serial)||0, draftSerial = 0, editPolicy = null;
var waveDrafts = {}, partialDrafts = {}, undoStates = [], redoStates = [];
var HISTORY_LIMIT = 16;
var shownWaveKey = null, shownPartialKey = null, shownWave = null, shownPartial = null;
var audioClock = -1, audioClockAt = 0, audioRate = 0;
var starterFrames = null, starterBankCache = [null,null];

function audio_clock(clock,rate) {
    clock=Number(clock);rate=Number(rate);
    if(!isFinite(clock)||clock<0||!isFinite(rate)||rate<8000||rate>384000)return;
    if(clock!==audioClock){audioClock=clock;audioClockAt=new Date().getTime();}
    audioRate=rate;
}

function waveKey() { return selectedSide + ':' + selectedFrame; }
function partialKey() { return selectedSide + ':' + selectedPartial; }
function sameValues(a,b) {
    if (!a || !b || a.length !== b.length) return false;
    for (var i=0;i<a.length;i++) if (Math.abs(Number(a[i])-Number(b[i]))>1e-12) return false;
    return true;
}
function draftLabels() {
    var waveDirty=own(waveDrafts,waveKey())?1:0,partialDirty=own(partialDrafts,partialKey())?1:0;
    ui('wave_edit_status',waveDirty ? 'Modified · not applied' : 'Applied');
    ui('partial_edit_status',partialDirty ? 'Modified · not applied' : 'Applied');
    ui('history_status',(undoStates.length ? 'Undo: '+undoStates[undoStates.length-1].label : 'Nothing to undo')+
        (redoStates.length ? ' · Redo available' : ''));
    assets.undo_count=undoStates.length;assets.redo_count=redoStates.length;
    assets.wave_dirty=waveDirty;assets.partial_dirty=partialDirty;
    outlet(2,'history',undoStates.length,redoStates.length);
    outlet(2,'draft',waveDirty,partialDirty);
    refreshThumbnails();
}
function starterBank(side) {
    var cached=starterBankCache[selectedSide];
    if(cached&&cached.frames===side.frames)return cached.matches;
    var matches=!!starterFrames&&side.frames.length===starterFrames.length;
    for(var i=0;matches&&i<side.frames.length;i++)matches=sameValues(side.frames[i],starterFrames[i]);
    starterBankCache[selectedSide]={frames:side.frames,matches:matches};return matches;
}
function refreshThumbnails() {
    if(!material)return;
    var o=null;try{o=host.patcher.getnamed('wave_bank_thumbnails');}catch(ignored){}
    if(!o)return;
    var side=material.sides[selectedSide],count=side.frames.length,pending=false;
    for(var i=0;i<count;i++)if(own(waveDrafts,selectedSide+':'+i))pending=true;
    var label=(starterBank(side)?'Starter bank':'Custom bank')+' · '+count+' frame'+(count===1?'':'s')+(pending?' · edits pending':'');
    o.message('begin_bank',label,count,selectedFrame);
    for(i=0;i<count;i++){
        var key=selectedSide+':'+i,dirty=own(waveDrafts,key),wave=dirty?waveDrafts[key].values:side.frames[i];
        var samples=resampleCycle(wave,64),args=['wave',i,dirty?1:0];
        for(var j=0;j<samples.length;j++)args.push(samples[j]);
        o.message.apply(o,args);
    }
    o.message('end_bank');
}
function storeDraft(kind,key,values) {
    var drafts=kind==='wave'?waveDrafts:partialDrafts;
    if(material&&!assets.busy){
        var parts=key.split(':'),side=material.sides[Number(parts[0])],index=Number(parts[1]);
        var committed=kind==='wave'?(side.frames[index]?resampleCycle(side.frames[index],128):null):side.partials[index];
        if(committed&&sameValues(values,committed)){delete drafts[key];draftLabels();return;}
    }
    if (drafts[key] && sameValues(drafts[key].values,values)) return;
    drafts[key]={values:values.slice(),revision:++draftSerial};draftLabels();
}
function draft_points() {
    try {
        var values=arr(arguments);if(values.length!==128)throw new Error('Draw 128 waveform points.');
        for(var i=0;i<values.length;i++)values[i]=finite(Number(values[i]),'wave point',-1,1);
        storeDraft('wave',waveKey(),values);
    } catch(e){errorStatus(e);}
}
function draft_partial(key,value) {
    try {
        var keys=['ratio','amplitude','phase','pan'],i=keys.indexOf(String(key));
        if(i<0)throw new Error('Unknown partial field.');
        var bounds=[[.0625,64],[0,1],[0,1],[-1,1]],k=partialKey();
        var values=own(partialDrafts,k)?partialDrafts[k].values.slice():material.sides[selectedSide].partials[selectedPartial].slice();
        values[i]=finite(Number(value),String(key),bounds[i][0],bounds[i][1]);
        storeDraft('partial',k,values);
    } catch(e){errorStatus(e);}
}
function captureDrafts() {
    if(!initialized || !material)return;
    var o=null,v,i,values;
    try{o=host.patcher.getnamed('mat_points');if(o)v=o.getvalueof();}catch(ignored){}
    if(shownWaveKey!==null && v instanceof Array && v.length===128 && !sameValues(v,shownWave)) {
        values=[];for(i=0;i<v.length;i++)values[i]=finite(Number(v[i]),'wave point',-1,1);
        storeDraft('wave',shownWaveKey,values);
    }
    if(shownPartialKey!==null && shownPartial) {
        values=[];var names=['ratio','amplitude','phase','pan'];
        for(i=0;i<4;i++)values[i]=uiNumber('mat_'+names[i],shownPartial[i]);
        if(!sameValues(values,shownPartial))storeDraft('partial',shownPartialKey,values);
    }
}
function draftMarker(kind,key) {
    var drafts=kind==='wave'?waveDrafts:partialDrafts;
    return {kind:kind,key:key,revision:own(drafts,key)?drafts[key].revision:-1};
}
function clearAppliedDraft(marker) {
    if(!marker)return;var drafts=marker.kind==='wave'?waveDrafts:partialDrafts;
    if(own(drafts,marker.key)&&drafts[marker.key].revision===marker.revision)delete drafts[marker.key];
}
function revert_wave() {delete waveDrafts[waveKey()];refreshUI();status('Selected waveform draft reverted.');}
function revert_partial() {delete partialDrafts[partialKey()];refreshUI();status('Selected partial draft reverted.');}
function transport(kind,ux) {
    if(!ux)return;
    if(kind==='material_begin')messnamed(parentId+'-material-transport',kind,ux.token,ux.policy);
    else messnamed(parentId+'-material-transport',kind,ux.token);
}
function beginUX(policy,label) {
    var ux={token:++uxSerial,policy:policy||'keep',label:label||'Material edit',previous:initialized?clone(material):null};
    assets.ux_serial=uxSerial;
    transport('material_begin',ux);return ux;
}
function remember(stack,state,label) {
    stack.push({state:state,label:label});if(stack.length>HISTORY_LIMIT)stack.shift();
}
function finishHistory(op) {
    if(op.history==='undo') {
        undoStates.pop();remember(redoStates,op.ux.previous,op.historyLabel);
    } else if(op.history==='redo') {
        redoStates.pop();remember(undoStates,op.ux.previous,op.historyLabel);
    } else if(op.ux.previous) {
        remember(undoStates,op.ux.previous,op.ux.label);redoStates=[];
    }
}
function historyMove(direction) {
    try {
        assertIdle();var stack=direction==='undo'?undoStates:redoStates;
        if(!stack.length)throw new Error(direction==='undo'?'Nothing to undo.':'Nothing to redo.');
        var entry=stack[stack.length-1],next=clone(entry.state),jobs=[];
        validateObject(next,false);
        for(var s=0;s<2;s++){addSideJobs(jobs,s,next.sides[s]);sourceJobs(jobs,s,next.sides[s].source);}
        runJobs(next,jobs,(direction==='undo'?'Undid: ':'Redid: ')+entry.label,false,null,{history:direction,historyLabel:entry.label});
    }catch(e){errorStatus(e);}
}
function undo(){historyMove('undo');}
function redo(){historyMove('redo');}
function apply_draw() {
    try{assertIdle();var key=waveKey(),draft=waveDrafts[key];
        if(!draft)throw new Error('Draw a waveform before applying.');
        draw_points.apply(host,draft.values);
    }catch(e){errorStatus(e);}
}
// Policy applies only to this accepted call. Async requests retain it in their own UX token.
function edit(command,policy) {
    var allowed={apply_draw:apply_draw,draw_points:draw_points,apply_partial:apply_partial,set_partial:set_partial,
        frame_count:frame_count,move_frame:move_frame,move_selected:move_selected,generate:generate,generate_bank:generate_bank,
        capture:capture,import_table:import_table,source_file:source_file,capture_spectrum:capture_spectrum,harmonic_bank:harmonic_bank,
        revert_wave:revert_wave,revert_partial:revert_partial,undo:undo,redo:redo};
    command=String(command);policy=String(policy);
    if(!own(allowed,command)||(policy!=='keep'&&policy!=='listen'&&policy!=='none')){errorStatus('Unknown material action or playback policy.');return;}
    var args=arr(arguments).slice(2),previous=editPolicy;editPolicy=policy;
    try{allowed[command].apply(host,args);}catch(e){errorStatus(e);}finally{editPolicy=previous;}
}
function draft_snapshot() {captureDrafts();return JSON.stringify({waves:waveDrafts,partials:partialDrafts});}
function restore_drafts(text) {
    text=String(text);if(text.length>MAX_STATE_CHARS)throw new Error('Draft snapshot is too large.');
    var parsed=JSON.parse(text),k,i,source,keys=['waves','partials'];
    if(!parsed||typeof parsed!=='object')throw new Error('Invalid draft snapshot.');
    for(var kind=0;kind<2;kind++){
        source=parsed[keys[kind]]||{};
        for(k in source)if(own(source,k)){
            if(!/^[01]:([0-9]|[12][0-9]|3[01])$/.test(k))throw new Error('Invalid draft address.');
            var values=source[k].values;
            if(!(values instanceof Array)||values.length!==(kind===0?128:4))throw new Error('Invalid draft values.');
            for(i=0;i<values.length;i++)finite(Number(values[i]),'draft value',kind===0?-1:[.0625,0,0,-1][i],kind===0?1:[64,1,1,1][i]);
        }
    }
    for(var type=0;type<2;type++){source=parsed[keys[type]]||{};for(k in source)if(own(source,k))storeDraft(type===0?'wave':'partial',k,source[k].values);}
    refreshUI();return true;
}
// Explicit workspace recovery replaces the whole draft set after the current
// workspace has been preserved. Live handoffs keep restore_drafts' merge policy.
function replace_drafts(text) {
    if(!initialized||assets.busy)throw new Error('Wait for materials before replacing workspace drafts.');
    text=String(text);if(text.length>MAX_STATE_CHARS)throw new Error('Draft snapshot is too large.');
    var parsed=JSON.parse(text),next={waves:{},partials:{}},keys=['waves','partials'],serial=draftSerial,count=0;
    if(!parsed||typeof parsed!=='object'||parsed instanceof Array)throw new Error('Invalid workspace draft snapshot.');
    for(var kind=0;kind<2;kind++){
        var source=parsed[keys[kind]];
        if(!source||typeof source!=='object'||source instanceof Array)throw new Error('Both workspace draft maps are required.');
        for(var key in source)if(own(source,key)){
            if(!/^[01]:([0-9]|[12][0-9]|3[01])$/.test(key)||++count>128)throw new Error('Invalid workspace draft address.');
            var entry=source[key],values=entry&&entry.values;
            if(!(values instanceof Array)||values.length!==(kind===0?128:4))throw new Error('Invalid workspace draft values.');
            var copy=[];
            for(var i=0;i<values.length;i++)copy[i]=finite(values[i],'workspace draft value',kind===0?-1:[.0625,0,0,-1][i],kind===0?1:[64,1,1,1][i]);
            // Revisions identify this live edit incarnation, not saved content.
            // They must stay newer than markers from any earlier Apply callback.
            next[keys[kind]][key]={values:copy,revision:++serial};
        }
    }
    waveDrafts=next.waves;partialDrafts=next.partials;draftSerial=serial;
    shownWaveKey=null;shownPartialKey=null;shownWave=null;shownPartial=null;
    refreshUI();return true;
}

function own(o,k) { return Object.prototype.hasOwnProperty.call(o,k); }
function clamp(v,lo,hi) { return Math.max(lo,Math.min(hi,v)); }
function clone(v) { return JSON.parse(JSON.stringify(v)); }
function arr(args) { return arrayfromargs(args); }
function finite(v,label,lo,hi) {
    if (typeof v !== 'number' || !isFinite(v)) throw new Error(label + ': finite number required');
    if (lo !== undefined && (v < lo || v > hi)) throw new Error(label + ': outside range');
    return v;
}
function integer(v,label,lo,hi) {
    finite(v,label,lo,hi);
    if (Math.floor(v) !== v) throw new Error(label + ': integer required');
    return v;
}
function sideIndex(v) {
    if (v === 'a' || v === 'A') return 0;
    if (v === 'b' || v === 'B') return 1;
    return integer(Number(v),'side',0,1);
}
function sideName(i) { return i ? 'B' : 'A'; }
function sideKey(i) { return i ? 'b' : 'a'; }
function status(s) {
    s=String(s);outlet(0,s);ui('mat_status',s);
    var names=['operation_status','wave_operation_status','partial_operation_status','audio_operation_status_a','audio_operation_status_b'];
    for(var i=0;i<names.length;i++)ui(names[i],s);
}
function errorStatus(e) { status('Material error: ' + (e.message || e)); }
function ui(name,value) {
    var o = null;
    try { o = host.patcher.getnamed(name); } catch (ignored) {}
    if (!o) return;
    if (value && typeof value === 'object' && value.length !== undefined) {
        var list = ['setlist'];
        for (var i = 0; i < value.length; i++) { var n = Number(value[i]); list.push(isFinite(n) ? Math.max(-1, Math.min(1, n)) : 0); }
        o.message.apply(o, list);
    }
    else o.message('set',value);
}
function uiNumber(name,fallback) {
    var o = null, v;
    try { o = host.patcher.getnamed(name); } catch (ignored) {}
    if (!o) return fallback;
    v = o.getvalueof(); if (v instanceof Array) v = v[0];
    v = Number(v); return isFinite(v) ? v : fallback;
}
function sendParam(k,v) { messnamed(parentId + '-expanded-params',k,v); }
function sendSound(k,v) {
    // The host owns sound parameters so saved values match the actual frame count.
    messnamed(parentId + '-expanded-ui',k,v);
    sendParam(k,v);
}
function buffer(name) {
    if (!own(buffers,name)) buffers[name] = new Buffer(parentId + '-' + name);
    return buffers[name];
}
function freeTask(t) {
    if (t && t.valid !== false) { t.cancel(); if (typeof t.freepeer === 'function') t.freepeer(); }
}
function later(fn,ms) {
    var t = new Task(function () {
        try { if (alive) fn(); }
        finally { if (t.valid !== false && typeof t.freepeer === 'function') t.freepeer(); }
    },host);
    t.schedule(ms); return t;
}
function busy(value) { assets.busy = value ? 1 : 0; outlet(2,'ready',value ? 0 : 1); }
function assertIdle() {
    if (!initialized) throw new Error('Materials are still initializing.');
    if (assets.busy) throw new Error('Wait for the current material operation.');
    readSpectra();
    captureDrafts();
}
function mute() { messnamed(parentId + '-expanded-mute','bang'); }
function normalizeWave(input) {
    var out = [], mean = 0, peak = 0, i;
    for (i=0;i<input.length;i++) mean += finite(Number(input[i]),'wave sample',-16,16);
    mean /= Math.max(1,input.length);
    for (i=0;i<input.length;i++) { out[i] = input[i]-mean; peak = Math.max(peak,Math.abs(out[i])); }
    var gain = peak > 1e-12 ? 0.95/peak : 0;
    for (i=0;i<out.length;i++) out[i] = out[i]*gain;
    return out;
}
function resampleCycle(input,n) {
    var out=[], len=input.length;
    if (len < 2) throw new Error('A cycle needs at least two samples.');
    for (var i=0;i<n;i++) {
        var x = i*len/n, j=Math.floor(x), t=x-j;
        out[i] = input[j]*(1-t)+input[(j+1)%len]*t;
    }
    return out;
}
function fft(real,imag,inverse) {
    var n=real.length, i,j=0,k,tmp,step,half,a,b,c,s,wr,wi,tr,ti,angle;
    for (i=1;i<n;i++) {
        k=n>>1; while (j & k) { j ^= k; k >>= 1; } j ^= k;
        if(i<j) { tmp=real[i];real[i]=real[j];real[j]=tmp;tmp=imag[i];imag[i]=imag[j];imag[j]=tmp; }
    }
    for(step=2;step<=n;step<<=1) {
        half=step>>1; angle=(inverse?2:-2)*Math.PI/step;c=Math.cos(angle);s=Math.sin(angle);
        for(i=0;i<n;i+=step) {
            wr=1;wi=0;
            for(j=0;j<half;j++) {
                a=i+j;b=a+half;tr=wr*real[b]-wi*imag[b];ti=wr*imag[b]+wi*real[b];
                real[b]=real[a]-tr;imag[b]=imag[a]-ti;real[a]+=tr;imag[a]+=ti;
                tmp=wr*c-wi*s;wi=wr*s+wi*c;wr=tmp;
            }
        }
    }
    if(inverse) for(i=0;i<n;i++) { real[i]/=n;imag[i]/=n; }
}
function spectrumOf(wave) {
    var re=wave.slice(),im=[];for(var i=0;i<N;i++) im[i]=0;
    fft(re,im,false);return {re:re,im:im};
}
function mipFromSpectrum(spec,limit) {
    var re=spec.re.slice(),im=spec.im.slice();re[0]=0;im[0]=0;
    for(var i=limit+1;i<N-limit;i++){re[i]=0;im[i]=0;}
    fft(re,im,true);return re;
}
function parity(v) { var p=0;while(v){p^=(v&1);v>>>=1;}return p; }
function reverseBits(v,bits) {var r=0;for(var i=0;i<bits;i++){r=(r<<1)|(v&1);v>>>=1;}return r;}
function inverseD4(a,d) {
    var q=Math.sqrt(3),den=4*Math.sqrt(2), h=[(1+q)/den,(3+q)/den,(3-q)/den,(1-q)/den];
    var g=[h[3],-h[2],h[1],-h[0]],n=a.length*2,out=[],i,j,k;
    for(i=0;i<n;i++)out[i]=0;
    for(i=0;i<a.length;i++)for(j=0;j<4;j++){k=(2*i+j)%n;out[k]+=h[j]*a[i]+g[j]*d[i];}
    return out;
}
function generatedWave(basis,shape,brightness) {
    basis=integer(Number(basis),'basis',0,2);shape=finite(Number(shape),'shape',0,1);brightness=finite(Number(brightness),'brightness',0,1);
    var wave=[],i,k,maxK=1+Math.floor(brightness*63),sum,weight,phase,code;
    if(basis===0) {
        for(i=0;i<N;i++) {
            sum=0;phase=2*Math.PI*i/N;
            for(k=1;k<=maxK;k++) {
                weight=Math.pow(k,-(2.3-1.8*shape));
                if(k%2===0)weight*=shape;
                sum+=weight*Math.sin(k*phase+0.5*Math.PI*shape*(k%3));
            }
            wave[i]=sum;
        }
    } else if(basis===1) {
        for(i=0;i<N;i++)wave[i]=0;
        for(k=1;k<=maxK;k++) {
            code=reverseBits(k^(k>>1),11);weight=Math.pow(k,-(2-1.5*shape));
            for(i=0;i<N;i++)wave[i]+=weight*(parity(i&code)?-1:1);
        }
    } else {
        var a=[0],d,scale=0,active=1+Math.floor(brightness*10),position;
        while(a.length<N) {
            d=[];scale++;
            for(i=0;i<a.length;i++) {
                position=(i/a.length+shape)%1;
                d[i]=scale<=active ? Math.pow(0.66,scale-1)*Math.sin(2*Math.PI*(position+0.17*scale)) : 0;
            }
            // The coarsest detail would otherwise be zero at some exact shapes.
            if(scale===1)d[0]=Math.cos(2*Math.PI*shape)+0.25;
            a=inverseD4(a,d);
        }
        wave=a;
    }
    return normalizeWave(wave);
}
function initialPartials() {
    var p=[];for(var i=0;i<PARTIALS;i++)p.push([i+1,i<16?1/(i+1):0,0,0]);return p;
}
function emptySpectrum() {var a=[];for(var i=0;i<PARTIALS*SPECTRA;i++)a[i]=0;return a;}
function emptySource() {return {id:'',path:'',frames:0,sample_rate:48000};}
function initialAudio(side) {
    var out=[],sr=48000,hz=side?220:110,length=48000;
    for(var i=0;i<length;i++) {
        var t=i/sr,phase=2*Math.PI*hz*t;
        var edge=Math.min(1,i/480,(length-1-i)/480);
        var motion=0.65+0.35*Math.pow(Math.sin(Math.PI*i/length),2);
        out[i]=edge*motion*(0.5*Math.sin(phase)+0.22*Math.sin(2*phase+side*0.3)+0.12*Math.sin(3*phase)+0.07*Math.sin((side?7:5)*phase));
    }
    return cacheAudio(out,sr,'');
}
function initialState() {
    var sides=[],frames=[],i;
    for(i=0;i<8;i++)frames.push(generatedWave(0,i/7,i/7));
    starterFrames=clone(frames);
    for(i=0;i<2;i++)sides.push({frames:clone(frames),partials:initialPartials(),spectra:emptySpectrum(),source:initialAudio(i)});
    return {format:FORMAT,cycle_size:N,sides:sides};
}
function exactKeys(obj,allowed,label) {
    if(!obj || typeof obj!=='object' || obj instanceof Array)throw new Error(label+': object required');
    for(var k in obj)if(own(obj,k)&&allowed.indexOf(k)<0)throw new Error(label+': unknown field '+k);
    for(var i=0;i<allowed.length;i++)if(!own(obj,allowed[i]))throw new Error(label+': missing '+allowed[i]);
}
function fileExists(path) {
    if(!path || typeof path!=='string')return false;
    var f=new File(path,'read'),ok=f.isopen;if(ok)f.close();return !!ok;
}
function validateObject(obj,checkFiles) {
    exactKeys(obj,['format','cycle_size','sides'],'material');
    if(obj.format!==FORMAT || obj.cycle_size!==N)throw new Error('Unsupported material format or cycle size.');
    if(!(obj.sides instanceof Array)||obj.sides.length!==2)throw new Error('Two material sides required.');
    for(var s=0;s<2;s++) {
        var side=obj.sides[s],i,j,v;
        exactKeys(side,['frames','partials','spectra','source'],'side');
        if(!(side.frames instanceof Array)||side.frames.length<1||side.frames.length>MAX_FRAMES)throw new Error('Use 1–32 wavetable frames.');
        for(i=0;i<side.frames.length;i++) {
            if(!(side.frames[i] instanceof Array)||side.frames[i].length!==N)throw new Error('Each cycle must contain 2048 samples.');
            for(j=0;j<N;j++)finite(side.frames[i][j],'cycle sample',-2,2);
        }
        if(!(side.partials instanceof Array)||side.partials.length!==PARTIALS)throw new Error('32 partial rows required.');
        for(i=0;i<PARTIALS;i++) {
            v=side.partials[i];if(!(v instanceof Array)||v.length!==4)throw new Error('Partial row needs ratio, amplitude, phase, pan.');
            finite(v[0],'partial ratio',0.0625,64);finite(v[1],'partial amplitude',0,1);finite(v[2],'partial phase',0,1);finite(v[3],'partial pan',-1,1);
        }
        if(!(side.spectra instanceof Array)||side.spectra.length!==PARTIALS*SPECTRA)throw new Error('512 spectral amplitudes required.');
        for(i=0;i<side.spectra.length;i++)finite(side.spectra[i],'spectral amplitude',0,16);
        var src=side.source;exactKeys(src,['id','path','frames','sample_rate'],'source');
        if(typeof src.id!=='string'||src.id.length>200||typeof src.path!=='string'||src.path.length>4096)throw new Error('Invalid source identity/path.');
        if(src.path.indexOf('\u0000')>=0)throw new Error('Invalid source path.');
        integer(src.frames,'source frames',0,MAX_AUDIO_FRAMES);finite(src.sample_rate,'source sample rate',8000,192000);
        if(src.frames>Math.ceil(src.sample_rate*10))throw new Error('Source exceeds ten seconds.');
        if(src.frames>0&&!/^audio-[A-Za-z0-9_-]+$/.test(src.id))throw new Error('Invalid audio source ID.');
        if(src.frames>0&&own(audioCache,src.id)&&(audioCache[src.id].samples.length!==src.frames||Math.abs(audioCache[src.id].sample_rate-src.sample_rate)>0.1))throw new Error('Audio cache metadata mismatch.');
        if(src.frames>0&&checkFiles&&!own(audioCache,src.id)) {
            if(!fileExists(src.path))throw new Error('Missing source audio for '+sideName(s)+': '+src.path);
            var info=soundFileInfo(src.path);
            if(Math.abs(info.sample_rate-src.sample_rate)>0.1||info.frames<src.frames)throw new Error('Saved source metadata no longer matches '+src.path);
        }
    }
    return obj;
}
function parseState(text,checkFiles) {
    if(typeof text!=='string'||text.length>MAX_STATE_CHARS)throw new Error('Material JSON missing or too large.');
    return validateObject(JSON.parse(text),checkFiles);
}
function validate_state(text) {try{parseState(text,true);return '';}catch(e){return String(e.message||e);}}
function publish() {assets.state=JSON.stringify(material);}
function refreshUI() {
    if(!material)return;
    var side=material.sides[selectedSide];selectedFrame=clamp(selectedFrame,0,side.frames.length-1);
    ui('mat_side',selectedSide);ui('mat_frame',selectedFrame);ui('mat_count',side.frames.length);ui('mat_partial',selectedPartial);
    shownWaveKey=waveKey();shownPartialKey=partialKey();
    shownWave=own(waveDrafts,shownWaveKey)?waveDrafts[shownWaveKey].values.slice():resampleCycle(side.frames[selectedFrame],128);
    ui('mat_points',shownWave);
    var p=own(partialDrafts,shownPartialKey)?partialDrafts[shownPartialKey].values:side.partials[selectedPartial];
    shownPartial=p.slice();ui('mat_ratio',p[0]);ui('mat_amplitude',p[1]);ui('mat_phase',p[2]);ui('mat_pan',p[3]);draftLabels();
    ui('mat_source_status',side.source.frames ? sideName(selectedSide)+': '+(side.source.frames/side.source.sample_rate).toFixed(2)+' seconds · '+Math.round(side.source.sample_rate)+' Hz' : sideName(selectedSide)+': no recorded source');
}
function readSpectra() {
    if (!material) return;
    for(var s=0;s<2;s++) {
        var b=buffer('spectral'+sideName(s)),values=b.peek(1,0,PARTIALS*SPECTRA);
        if(!(values instanceof Array)||values.length!==PARTIALS*SPECTRA)throw new Error('Spectral buffer is unavailable.');
        for(var i=0;i<values.length;i++)values[i]=clamp(isFinite(values[i])?values[i]:0,0,16);
        material.sides[s].spectra=values;
    }
}
function snapshot() {
    assertIdle();publish();return assets.state;
}
function readMono(b,count) {
    var channels=Math.min(2,Math.max(1,b.channelcount())),out=[],i,c,chunk,k;
    for(i=0;i<count;i++)out[i]=0;
    for(c=1;c<=channels;c++)for(i=0;i<count;i+=4096) {
        chunk=b.peek(c,i,Math.min(4096,count-i));if(!(chunk instanceof Array))chunk=[chunk];
        for(k=0;k<chunk.length;k++)out[i+k]+=clamp(isFinite(chunk[k])?chunk[k]:0,-1,1)/channels;
    }
    return out;
}
function cacheAudio(samples,sr,path) {
    var id='audio-'+sessionStamp+'-'+(++sourceSerial);
    audioCache[id]={samples:samples,sample_rate:sr,path:path||''};
    return {id:id,path:path||'',frames:samples.length,sample_rate:sr};
}
function addBufferJobs(jobs,name,data,channels) {
    var b=buffer(name);jobs.push(function(){b.send('sizeinsamps',data.length,channels||1);});
    for(var i=0;i<data.length;i+=4096)(function(offset){jobs.push(function(){b.poke(1,offset,data.slice(offset,offset+4096));});})(i);
}
function addSideJobs(jobs,sideIndexValue,side) {
    var letter=sideName(sideIndexValue),b=buffer('wt'+letter),currentSpec=null;
    jobs.push(function(){b.send('sizeinsamps',N*MAX_FRAMES*MIPS,1);b.send('clear');});
    for(var frame=0;frame<side.frames.length;frame++)(function(f){
        jobs.push(function(){currentSpec=spectrumOf(side.frames[f]);});
        for(var level=0;level<MIPS;level++)(function(l){jobs.push(function(){b.poke(1,(l*MAX_FRAMES+f)*N,mipFromSpectrum(currentSpec,mipLimits[l]));});})(level);
    })(frame);
    jobs.push(function(){
        var p=buffer('partial'+letter);p.send('sizeinsamps',PARTIALS,4);
        for(var c=0;c<4;c++){var values=[];for(var k=0;k<PARTIALS;k++)values[k]=side.partials[k][c];p.poke(c+1,0,values);}
        var spectral=buffer('spectral'+letter);spectral.send('sizeinsamps',PARTIALS*SPECTRA,1);spectral.poke(1,0,side.spectra);
        sendSound('x_'+sideKey(sideIndexValue)+'_frames',side.frames.length);
    });
}
function sourceJobs(jobs,s,source) {
    var b=buffer('source'+sideName(s));
    if(source.frames===0) {
        jobs.push(function(){b.send('sizeinsamps',2,1);b.send('clear');sendParam('source_frames_'+sideKey(s),0);sendParam('source_sr_'+sideKey(s),48000);});return;
    }
    var cached=audioCache[source.id];
    if(!cached)throw new Error('Source must be staged before commit.');
    addBufferJobs(jobs,'source'+sideName(s),cached.samples,1);
    jobs.push(function(){b.send('sr',cached.sample_rate);sendParam('source_frames_'+sideKey(s),cached.samples.length);sendParam('source_sr_'+sideKey(s),cached.sample_rate);});
}
function copyDraftMap(drafts) {var result={};for(var key in drafts)if(own(drafts,key))result[key]=drafts[key];return result;}
function restoreDraftMap(drafts,previous) {
    // Preserve revisions created during a synchronous native/UI callback.
    for(var key in previous)if(own(previous,key)&&(!own(drafts,key)||drafts[key].revision<=previous[key].revision))drafts[key]=previous[key];
}
function restoreFinalState(op) {
    var previous=op.finalBefore;if(!previous)return;
    material=previous.material;initialized=previous.initialized;
    undoStates=previous.undo;redoStates=previous.redo;
    restoreDraftMap(waveDrafts,previous.waves);restoreDraftMap(partialDrafts,previous.partials);
    assets.undo_count=undoStates.length;assets.redo_count=redoStates.length;
    assets.wave_dirty=own(waveDrafts,waveKey())?1:0;assets.partial_dirty=own(partialDrafts,partialKey())?1:0;
    publish();op.finalBefore=null;
}
function finishOperation(next,message) {
    var op=operation,wasRestore=op&&op.isRestore;
    op.finalBefore={material:material,initialized:initialized,undo:undoStates.slice(),redo:redoStates.slice(),
        waves:copyDraftMap(waveDrafts),partials:copyDraftMap(partialDrafts)};
    captureDrafts();material=next;initialized=true;finishHistory(op);clearAppliedDraft(op.clearDraft);
    operation=null;publish();refreshUI();sendParam('x_ready',1);
    if(wasRestore){assets.restore_status='success';assets.restore_error='';}
    busy(false);status(message);
    // Consumer callback errors after terminal delivery cannot uncommit an
    // already successful operation or cause a contradictory second terminal.
    op.terminal='success';op.finalBefore=null;
    try{transport('material_success',op.ux);}catch(ignored){}
}
function restoreError(e) {assets.restore_status='error';assets.restore_error=String(e.message||e);}
function failJobs(op,error) {
    if(op.terminal)return;
    // Final UI/parameter callbacks can throw after logical activation. Restore
    // material/history as well as buffers, retaining newer draft revisions.
    try{restoreFinalState(op);}catch(ignored){}
    operation=op;
    try{busy(true);}catch(ignored){}
    try{sendParam('x_ready',0);}catch(ignored){}
    if(op.isRestore)restoreError(error);
    if(op.cancel){try{op.cancel();}catch(ignored){}}
    // Keep the last committed state recoverable even if a native buffer write fails.
    var rollback=[],at=0,previous=op.ux.previous;
    function done(rollbackError){
        operation=null;
        try{refreshUI();}catch(ignored){}
        try{busy(false);}catch(ignored){}
        try{draftLabels();}catch(ignored){}
        try{errorStatus(error+(rollbackError?' · recovery: '+rollbackError:''));}catch(ignored){}
        op.terminal='failure';try{transport('material_failure',op.ux);}catch(ignored){}
    }
    if(!previous){done();return;}
    try{for(var s=0;s<2;s++){addSideJobs(rollback,s,previous.sides[s]);sourceJobs(rollback,s,previous.sides[s].source);}}
    catch(e){sendParam('x_ready',0);done(e.message||e);return;}
    function recover(){
        if(!alive||operation!==op)return;
        try{if(at<rollback.length){rollback[at++]();jobTask=later(recover,1);}
            else{sendParam('x_ready',1);done();}}
        catch(e){sendParam('x_ready',0);done(e.message||e);}
    }
    jobTask=later(recover,1);
}
function runJobs(next,jobs,message,isRestore,ux,details) {
    var token=++generation,at=0;details=details||{};
    ux=ux||beginUX(isRestore?'none':(editPolicy||'keep'),message);
    operation={token:token,isRestore:!!isRestore,ux:ux,clearDraft:details.clearDraft,history:details.history,historyLabel:details.historyLabel,cancel:details.cancel};
    var op=operation;busy(true);mute();status('Updating material…');
    function work() {
        if(token!==generation||!alive||operation!==op)return;
        try {
            if(at===0)sendParam('x_ready',0);
            if(at<jobs.length){var wait=jobs[at++]();jobTask=later(work,typeof wait==='number'?Math.max(1,wait):1);}
            else finishOperation(next,message);
        } catch(e){failJobs(op,e.message||e);}
    }
    jobTask=later(work,60);
}
function commit(next,sides,message,includeSources,isRestore,ux,details) {
    validateObject(next,true);var jobs=[];
    for(var i=0;i<sides.length;i++){var s=sides[i];addSideJobs(jobs,s,next.sides[s]);if(includeSources)sourceJobs(jobs,s,next.sides[s].source);}
    runJobs(next,jobs,message,isRestore,ux,details);
}
function init() {
    if(initialized||assets.busy)return;
    try {
        material=initialState();
        var jobs=[];for(var s=0;s<2;s++){addSideJobs(jobs,s,material.sides[s]);sourceJobs(jobs,s,material.sides[s].source);}
        runJobs(material,jobs,'Factory waveforms and editable banks ready.',false,beginUX('none','Initialize materials'));
    }catch(e){busy(false);errorStatus(e);}
}
function select_side(v) {try{captureDrafts();selectedSide=sideIndex(v);refreshUI();}catch(e){errorStatus(e);}}
function select_frame(v) {try{captureDrafts();selectedFrame=integer(Number(v),'frame',0,MAX_FRAMES-1);refreshUI();}catch(e){errorStatus(e);}}
function select_partial(v) {try{captureDrafts();selectedPartial=integer(Number(v),'partial',0,PARTIALS-1);refreshUI();}catch(e){errorStatus(e);}}
function draw_points() {
    try{assertIdle();var points=arr(arguments);if(points.length<2||points.length>2048)throw new Error('Draw 2–2048 points.');
        var next=clone(material),marker=draftMarker('wave',waveKey());next.sides[selectedSide].frames[selectedFrame]=normalizeWave(resampleCycle(points,N));commit(next,[selectedSide],'Drawn frame applied.',false,false,null,{clearDraft:marker});
    }catch(e){errorStatus(e);}
}
function frame_count(v) {
    try{assertIdle();var count=integer(Number(v),'frame count',1,MAX_FRAMES),next=clone(material),f=next.sides[selectedSide].frames;
        while(f.length<count)f.push(f[f.length-1].slice());f.length=count;commit(next,[selectedSide],'Frame count updated.',false);
    }catch(e){errorStatus(e);}
}
function move_frame(index,delta) {
    try{assertIdle();var next=clone(material),f=next.sides[selectedSide].frames,i=integer(Number(index),'frame',0,f.length-1),j=clamp(i+integer(Number(delta),'direction',-1,1),0,f.length-1),tmp=f[i];f[i]=f[j];f[j]=tmp;selectedFrame=j;commit(next,[selectedSide],'Frames reordered.',false);}catch(e){errorStatus(e);}
}
function move_selected(delta) {move_frame(selectedFrame,delta);}
function generate(basis,shape,brightness) {
    try{assertIdle();if(arguments.length===0){basis=uiNumber('mat_basis',0);shape=uiNumber('mat_shape',0.5);brightness=uiNumber('mat_brightness',0.5);}
        var next=clone(material);next.sides[selectedSide].frames[selectedFrame]=generatedWave(basis,shape,brightness);commit(next,[selectedSide],'Generated frame updated.',false);
    }catch(e){errorStatus(e);}
}
function generate_bank(basis,shape,brightness) {
    try{assertIdle();if(arguments.length===0){basis=uiNumber('mat_basis',0);shape=uiNumber('mat_shape',0.5);brightness=uiNumber('mat_brightness',0.5);}
        var next=clone(material),f=next.sides[selectedSide].frames;for(var i=0;i<f.length;i++)f[i]=generatedWave(basis,(Number(shape)+i/f.length)%1,brightness);commit(next,[selectedSide],'Generated waveform bank updated.',false);
    }catch(e){errorStatus(e);}
}
function set_partial(index,ratio,amplitude,phase,pan) {
    try{assertIdle();index=integer(Number(index),'partial',0,31);ratio=finite(Number(ratio),'ratio',0.0625,64);amplitude=finite(Number(amplitude),'amplitude',0,1);phase=finite(Number(phase),'phase',0,1);pan=finite(Number(pan),'pan',-1,1);
        var values=[ratio,amplitude,phase,pan],b=buffer('partial'+sideName(selectedSide));
        // A single coefficient edit is small; one shared mute precedes its delayed write.
        var next=clone(material),marker=draftMarker('partial',selectedSide+':'+index);next.sides[selectedSide].partials[index]=values;runJobs(next,[function(){for(var c=0;c<4;c++)b.poke(c+1,index,values[c]);}],'Partial applied.',false,null,{clearDraft:marker});
    }catch(e){errorStatus(e);}
}
function apply_partial() {
    try{assertIdle();var k=partialKey();if(!own(partialDrafts,k))throw new Error('Edit a partial before applying.');var p=partialDrafts[k].values;
        set_partial(selectedPartial,p[0],p[1],p[2],p[3]);}catch(e){errorStatus(e);}
}
function harmonic_bank() {
    try{assertIdle();var next=clone(material);next.sides[selectedSide].partials=initialPartials();commit(next,[selectedSide],'Harmonic bank restored.',false);}catch(e){errorStatus(e);}
}
function capture(startMs,lengthMs) {
    try{assertIdle();if(arguments.length===0){startMs=uiNumber('mat_capture_start',0);lengthMs=uiNumber('mat_capture_length',10);}
        startMs=finite(Number(startMs),'capture start',0,10000);lengthMs=finite(Number(lengthMs),'capture length',0.05,10000);
        var src=material.sides[selectedSide].source;if(!src.frames)throw new Error('Load or record source audio first.');
        var first=Math.floor(startMs*src.sample_rate/1000),count=Math.round(lengthMs*src.sample_rate/1000);
        if(count<2||first+count>src.frames)throw new Error('Capture slice lies outside source audio.');
        var samples=buffer('source'+sideName(selectedSide)).peek(1,first,count),next=clone(material);
        next.sides[selectedSide].frames[selectedFrame]=normalizeWave(resampleCycle(samples,N));commit(next,[selectedSide],'Source slice converted into a cycle.',false);
    }catch(e){errorStatus(e);}
}
function pathArgs(args) {var a=arr(args),s=a.join(' ');if(!s||s.length>4096)throw new Error('A valid audio path is required.');return s;}
function ascii(bytes,offset,count){var s='';for(var i=0;i<count;i++)s+=String.fromCharCode(bytes[offset+i]);return s;}
function uint16(bytes,offset,big){return big?bytes[offset]*256+bytes[offset+1]:bytes[offset]+bytes[offset+1]*256;}
function uint32(bytes,offset,big){return big?((bytes[offset]*256+bytes[offset+1])*256+bytes[offset+2])*256+bytes[offset+3]:((bytes[offset+3]*256+bytes[offset+2])*256+bytes[offset+1])*256+bytes[offset];}
function soundFileInfo(path) {
    // Inspect only container metadata before asking Max to decode a bounded span.
    // This avoids padding a short file to ten seconds or loading a long file in full.
    var f=new File(path,'read');if(!f.isopen)throw new Error('Audio file does not exist: '+path);
    try {
        if(f.eof<12)throw new Error('Audio file is too short.');
        var h=f.readbytes(12),tag=ascii(h,0,4),type=ascii(h,8,4),big=tag==='FORM'||tag==='RIFX',offset=12,count=0;
        var rate=0,channels=0,block=0,dataBytes=0,frames=0;
        if(!((tag==='RIFF'||tag==='RIFX')&&type==='WAVE')&&!(tag==='FORM'&&(type==='AIFF'||type==='AIFC')))throw new Error('Choose an uncompressed WAV or AIFF file.');
        while(offset+8<=f.eof&&count++<4096) {
            f.position=offset;var ch=f.readbytes(8),id=ascii(ch,0,4),size=uint32(ch,4,big);
            if(offset+8+size>f.eof)throw new Error('Truncated audio chunk.');
            if(id==='fmt '&&type==='WAVE') {
                if(size<16)throw new Error('Invalid WAV format chunk.');var fmt=f.readbytes(16),encoding=uint16(fmt,0,big);
                if(encoding!==1&&encoding!==3&&encoding!==65534)throw new Error('Use PCM or floating-point WAV.');
                channels=uint16(fmt,2,big);rate=uint32(fmt,4,big);block=uint16(fmt,12,big);
            } else if(id==='data'&&type==='WAVE')dataBytes=size;
            else if(id==='COMM'&&(type==='AIFF'||type==='AIFC')) {
                if(size<18)throw new Error('Invalid AIFF common chunk.');var comm=f.readbytes(18);channels=uint16(comm,0,true);frames=uint32(comm,2,true);
                var exponent=uint16(comm,8,true),hi=uint32(comm,10,true),lo=uint32(comm,14,true);
                if(exponent&32768)throw new Error('Invalid AIFF sample rate.');
                rate=Math.pow(2,exponent-16383)*(hi/2147483648+lo/9223372036854775808);
            }
            offset+=8+size+(size%2);
        }
        if(type==='WAVE')frames=block?Math.floor(dataBytes/block):0;
        finite(rate,'audio sample rate',8000,192000);integer(channels,'audio channels',1,64);integer(frames,'audio frames',2,2147483647);
        return {frames:frames,sample_rate:rate,channels:channels};
    }finally{f.close();}
}
function decodeStaged(name,path,info,frames) {
    // Native import/read can retain the staging buffer's original one-ms
    // allocation. Allocate exact bounded frames first; read does not resize.
    frames=integer(Number(frames),'decoded frames',2,MAX_AUDIO_FRAMES);
    var channels=Math.min(2,info.channels),b=buffer(name);
    b.send('sr',info.sample_rate);b.send('sizeinsamps',frames,channels);
    b.send('read',path,0,(frames+.5)*1000/info.sample_rate,channels);
}
function decodedFileInfo(p) {
    // Trust explicit container/native metadata, never a rate inferred from a
    // possibly rounded millisecond duration. Recheck asynchronous file changes.
    var current=soundFileInfo(p.path),expected=p.info;
    if(Math.abs(current.sample_rate-expected.sample_rate)>.1||current.frames!==expected.frames||current.channels!==expected.channels)
        throw new Error('Source audio no longer matches its validated sample rate/length: '+p.path);
    return current;
}
function beginRead(kind,path,details) {
    assertIdle();assertDecoderReady(kind);if(!fileExists(path))throw new Error('Audio file does not exist: '+path);
    var info=soundFileInfo(path);
    if(kind==='table'&&info.frames!==details.size*details.count)throw new Error('File has '+info.frames+' samples per channel; expected exactly '+(details.size*details.count)+'. Set cycle size and frame count explicitly.');
    details.info=info;
    details.frames=kind==='table'?info.frames:Math.min(info.frames,Math.floor(info.sample_rate*10),MAX_AUDIO_FRAMES);
    details.ux=beginUX(editPolicy||'keep',kind==='table'?'Import wavetable':'Load source audio');
    busy(true);pendingRead=details;pendingRead.kind=kind;pendingRead.path=path;pendingRead.token=++generation;
    timeoutTask=later(function(){if(pendingRead&&pendingRead.token===details.token){pendingRead=null;decoderQuarantine[kind]=true;timeoutTask=null;busy(false);status(decoderWaitMessage(kind));transport('material_failure',details.ux);}},15000);
    // Native decoding uses an isolated staging buffer; current playable material is preserved until validation succeeds.
    try{
        decodeStaged(kind==='table'?'tableImport':'sourceImport',path,info,details.frames);
    }catch(e){pendingRead=null;freeTask(timeoutTask);timeoutTask=null;busy(false);transport('material_failure',details.ux);throw e;}
}
function decoderWaitMessage(kind) {return 'Previous '+(kind==='table'?'wavetable':'source audio')+' decoder is still finishing after a timeout. Current sound retained. Retry after it finishes; reopen this patch if it never returns.';}
function assertDecoderReady(kind) {if(decoderQuarantine[kind])throw new Error(decoderWaitMessage(kind));}
function drainTimedOutDecoder(kind) {
    if(!decoderQuarantine[kind])return false;
    // buffer~ completion bangs carry no request identifier. Never assign a late
    // completion to a newer request using the same isolated staging buffer.
    decoderQuarantine[kind]=false;status('Previous '+(kind==='table'?'wavetable':'source audio')+' decoder finished. Retry the requested load.');return true;
}
function import_table() {
    try{var path=pathArgs(arguments),size=integer(uiNumber('mat_import_size',2048),'import cycle size',16,16384),count=integer(uiNumber('mat_import_frames',1),'import frames',1,32);beginRead('table',path,{side:selectedSide,size:size,count:count});}catch(e){errorStatus(e);}
}
function import_ready() {
    if(drainTimedOutDecoder('table'))return;
    if(!pendingRead||pendingRead.kind!=='table')return;
    var p=pendingRead;pendingRead=null;freeTask(timeoutTask);timeoutTask=null;
    try{decodedFileInfo(p);var b=buffer('tableImport');if(b.framecount()!==p.size*p.count)throw new Error('File has '+b.framecount()+' samples per channel; expected exactly '+(p.size*p.count)+'. Set cycle size and frame count explicitly.');
        var samples=readMono(b,p.size*p.count),next=clone(material),f=[];
        for(var i=0;i<p.count;i++)f.push(normalizeWave(resampleCycle(samples.slice(i*p.size,(i+1)*p.size),N)));
        next.sides[p.side].frames=f;commit(next,[p.side],'Imported '+p.count+' wavetable frames.',false,false,p.ux);
    }catch(e){busy(false);errorStatus(e);transport('material_failure',p.ux);}
}
function source_file() {try{beginRead('source',pathArgs(arguments),{side:selectedSide});}catch(e){errorStatus(e);}}
function source_ready() {
    if(drainTimedOutDecoder('source'))return;
    if(!pendingRead||pendingRead.kind!=='source')return;
    var p=pendingRead;pendingRead=null;freeTask(timeoutTask);timeoutTask=null;
    try{var info=decodedFileInfo(p),b=buffer('sourceImport'),sr=info.sample_rate,count=p.frames;
        if(b.framecount()!==count)throw new Error('Decoded source length does not match its bounded allocation.');
        var ref=cacheAudio(readMono(b,count),sr,p.path),next=clone(material);next.sides[p.side].source=ref;
        var jobs=[];sourceJobs(jobs,p.side,ref);runJobs(next,jobs,'Source audio loaded (maximum ten seconds).',false,p.ux);
    }catch(e){busy(false);errorStatus(e);transport('material_failure',p.ux);}
}
function begin_recording(sideValue,sampleRate) {
    var accepted=null;
    try{assertIdle();var s=sideIndex(sideValue),sr=finite(Number(sampleRate),'sample rate',8000,192000);
        accepted={side:s,sample_rate:sr,ux:beginUX('none','Record source audio')};recording=accepted;busy(true);mute();buffer('record'+sideName(s)).send('sr',sr);buffer('record'+sideName(s)).send('sizeinsamps',Math.floor(sr*10),1);buffer('record'+sideName(s)).send('clear');outlet(2,'record_begin',s);status('Recording source '+sideName(s)+' — ten seconds maximum.');return true;
    }catch(e){if(accepted){recording=null;busy(false);transport('material_failure',accepted.ux);}errorStatus(e);return false;}
}
function cancel_recording() {if(recording){var canceled=recording;outlet(2,'record_cancel',recording.side);recording=null;busy(false);status('Recording canceled; previous source retained.');transport('material_failure',canceled.ux);}}
function recording_done(sideValue,frameCount,sampleRate) {
    try{var s=sideIndex(sideValue);if(!recording||recording.side!==s)throw new Error('No matching recording is active.');
        var b=buffer('record'+sideName(s)),sr=finite(Number(sampleRate),'sample rate',8000,192000);
        if(Math.abs(sr-recording.sample_rate)>0.1)throw new Error('Sample rate changed during recording.');
        var count=integer(Number(frameCount),'recorded frames',2,Math.min(b.framecount(),Math.floor(sr*10),MAX_AUDIO_FRAMES));
        var next=clone(material),ref=cacheAudio(readMono(b,count),sr,''),ux=recording.ux;next.sides[s].source=ref;var jobs=[];sourceJobs(jobs,s,ref);recording=null;runJobs(next,jobs,'Recording captured. SAVE SOUND includes its audio sidecar.',false,ux);
    }catch(e){var failed=recording;recording=null;busy(false);errorStatus(e);if(failed)transport('material_failure',failed.ux);}
}
function capture_spectrum(sideValue,frame) {
    try{assertIdle();var s=sideIndex(sideValue);frame=integer(Number(frame),'spectral frame',0,15);
        if(audioClock<0||new Date().getTime()-audioClockAt>250)throw new Error('Start audio before capturing a spectrum.');
        var next=clone(material),captureClock=-1,captureRate=audioRate,previousCounter=captureCounters[s],triggered=false;
        runJobs(next,[function(){captureClock=audioClock;sendSound('x_'+sideKey(s)+'_spectral_store',frame);captureCounters[s]=(captureCounters[s]+1)%1000000;triggered=true;sendParam('sp_capture_'+sideKey(s),captureCounters[s]);return 100;},
            function(){
                if(audioClock===captureClock||audioRate!==captureRate||new Date().getTime()-audioClockAt>250)throw new Error('Audio stopped or changed during spectral capture. Previous stored spectra retained.');
                var values=buffer('spectral'+sideName(s)).peek(1,0,PARTIALS*SPECTRA);if(!(values instanceof Array)||values.length!==PARTIALS*SPECTRA)throw new Error('Spectral capture buffer is unavailable.');for(var i=0;i<values.length;i++)values[i]=clamp(finite(Number(values[i]),'spectral value'),0,16);next.sides[s].spectra=values;}],
            'Spectral frame captured for '+sideName(s)+'.',false,null,{cancel:function(){if(triggered){captureCounters[s]=previousCounter;sendParam('sp_capture_'+sideKey(s),previousCounter);}}});
    }catch(e){errorStatus(e);}
}
function writeWave(path,samples,sr) {
    var f=new File(path,'write');if(!f.isopen)throw new Error('Cannot write source audio: '+path);
    try{f.eof=0;f.byteorder='little';f.writechars(['R','I','F','F']);f.writeint32([48+samples.length*4]);f.writechars(['W','A','V','E','f','m','t',' ']);f.writeint32([16]);f.writeint16([3,1]);f.writeint32([Math.round(sr),Math.round(sr)*4]);f.writeint16([4,32]);f.writechars(['f','a','c','t']);f.writeint32([4,samples.length]);f.writechars(['d','a','t','a']);f.writeint32([samples.length*4]);for(var i=0;i<samples.length;i+=4096){var before=f.position,chunk=samples.slice(i,i+4096);f.writefloat32(chunk);if(f.position-before!==chunk.length*4)throw new Error('Source audio could not be written completely.');}if(f.position!==56+samples.length*4||f.eof!==f.position)throw new Error('Source audio write is incomplete.');}finally{f.close();}
}
function basename(path) {var i=Math.max(path.lastIndexOf('/'),path.lastIndexOf('\\'),path.lastIndexOf(':'));return path.substring(i+1);}
function dirname(path) {var i=Math.max(path.lastIndexOf('/'),path.lastIndexOf('\\'),path.lastIndexOf(':'));return i>=0?path.substring(0,i+1):'';}
function resolve_state(text,presetPath) {
    var value=parseState(String(text),false),dir=dirname(String(presetPath));
    for(var s=0;s<2;s++){var src=value.sides[s].source;if(src.path&&src.path.indexOf('/')<0&&src.path.indexOf('\\')<0&&src.path.indexOf(':')<0)src.path=dir+src.path;}
    return JSON.stringify(value);
}
function prepare_bundle_save(presetPath,statesJson,token) {
    assertIdle();token=String(token);if(!/^[A-Za-z0-9_-]{1,160}$/.test(token))throw new Error('Invalid save transaction.');
    var input=JSON.parse(String(statesJson)),fields=['materials','scene_materials_a','scene_materials_b'],states={},list=[],bindings=[],identities={};
    // Validate every scene before staging any bytes. Unrecalled scene audio is
    // collected too; it is never allowed to retain an old absolute dependency.
    for(var k=0;k<fields.length;k++){var key=fields[k];states[key]=input[key]===null||input[key]===undefined?null:parseState(JSON.stringify(input[key]),true);}
    for(var j=0;j<fields.length;j++){
        var field=fields[j],value=states[field];if(!value)continue;
        for(var s=0;s<2;s++){
            var src=value.sides[s].source;if(!src.frames)continue;
            var identity=src.id+'|'+src.frames+'|'+src.sample_rate+'|'+(own(audioCache,src.id)?'cached':src.path),index;
            if(own(identities,identity))index=identities[identity];
            else{
                index=list.length;identities[identity]=index;
                var cached=audioCache[src.id],path=src.path,staged=false;
                if(cached&&cached.durable_path&&fileExists(cached.durable_path))path=cached.durable_path;
                else if(cached){path=dirname(String(presetPath))+'.dualosc-save-'+token+'-source-'+index+'.wav';writeWave(path,cached.samples,cached.sample_rate);staged=true;}
                list.push({id:src.id,path:path,frames:src.frames,sample_rate:src.sample_rate,staged:staged});
            }
            bindings.push({field:field,side:s,asset:index});
        }
    }
    return JSON.stringify({states:states,assets:list,bindings:bindings});
}
function bundle_committed(pathsJson) {
    var paths=JSON.parse(String(pathsJson));
    for(var i=0;i<paths.length;i++){var item=paths[i];if(own(audioCache,item.id)&&typeof item.path==='string')audioCache[item.id].durable_path=item.path;}
}
function restore_state(text) {
    assertIdle();var next=parseState(String(text),true),unloaded=[];
    for(var s=0;s<2;s++)if(next.sides[s].source.frames&&!own(audioCache,next.sides[s].source.id))unloaded.push(s);
    if(unloaded.length)assertDecoderReady('source');
    assets.restore_status='pending';assets.restore_error='';
    if(!unloaded.length){commit(next,[0,1],'Material state restored.',true,true);return true;}
    // Stage all referenced sources before changing any currently playable buffer.
    var ux=beginUX('none','Restore materials');busy(true);var token=++generation,index=0;operation={restore:next,unloaded:unloaded,index:0,token:token,isRestore:true,ux:ux};
    function stageNext(){
        if(!operation||operation.token!==token)return;
        if(index>=unloaded.length){operation=null;freeTask(timeoutTask);timeoutTask=null;commit(next,[0,1],'Material state restored.',true,true,ux);return;}
        var s=unloaded[index++],src=next.sides[s].source;
        var info=soundFileInfo(src.path);
        if(Math.abs(info.sample_rate-src.sample_rate)>0.1||info.frames<src.frames)throw new Error('Saved source metadata no longer matches '+src.path);
        pendingRead={kind:'restore',side:s,path:src.path,next:next,continuation:stageNext,token:token,ux:ux,info:info,frames:src.frames};
        decodeStaged('sourceImport',src.path,info,src.frames);
    }
    timeoutTask=later(function(){if(operation&&operation.token===token){operation=null;pendingRead=null;decoderQuarantine.source=true;timeoutTask=null;restoreError('Source restoration did not complete. '+decoderWaitMessage('source'));busy(false);status(assets.restore_error);transport('material_failure',ux);}},15000);
    try{stageNext();return true;}catch(e){operation=null;pendingRead=null;freeTask(timeoutTask);timeoutTask=null;restoreError(e);busy(false);transport('material_failure',ux);throw e;}
}
function restore_source_ready() {
    if(drainTimedOutDecoder('source'))return;
    if(!pendingRead||pendingRead.kind!=='restore')return;
    var p=pendingRead;pendingRead=null;
    try{var info=decodedFileInfo(p),b=buffer('sourceImport'),src=p.next.sides[p.side].source,sr=info.sample_rate,count=b.framecount();
        if(Math.abs(sr-src.sample_rate)>0.1||count!==src.frames)throw new Error('Source audio no longer matches its saved sample rate/length: '+src.path);
        var samples=readMono(b,src.frames);audioCache[src.id]={samples:samples,sample_rate:src.sample_rate,path:src.path};
        p.continuation();
    }catch(e){operation=null;pendingRead=null;freeTask(timeoutTask);timeoutTask=null;restoreError(e);busy(false);errorStatus(e);transport('material_failure',p.ux);}
}
function source_import_ready() {if(pendingRead&&pendingRead.kind==='restore')restore_source_ready();else source_ready();}
function restore() {try{return restore_state(String(assets.pending));}catch(e){errorStatus(e);return false;}}
function notifydeleted() {
    var ux=operation?operation.ux:pendingRead?pendingRead.ux:recording?recording.ux:null;
    if(ux)transport('material_failure',ux);
    alive=false;generation++;freeTask(jobTask);freeTask(timeoutTask);assets.busy=0;
}

// Shared functions are installed synchronously as js loads; init is an explicit delayed host message.
assets.busy=0;
assets.is_initialized=function(){return initialized;};
assets.restore_status='idle';
assets.restore_error='';
sendParam('x_ready',0);
assets.snapshot=snapshot;
assets.validate_state=validate_state;
assets.prepare_bundle_save=prepare_bundle_save;
assets.bundle_committed=bundle_committed;
assets.resolve_state=resolve_state;
assets.restore_state=restore_state;
assets.max_state_chars=MAX_STATE_CHARS;
assets.draft_snapshot=draft_snapshot;
assets.restore_drafts=restore_drafts;
assets.replace_drafts=replace_drafts;
assets.undo_count=0;assets.redo_count=0;
assets.wave_dirty=0;assets.partial_dirty=0;
