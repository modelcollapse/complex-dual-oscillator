/* Selection Auto Play acceptance checks. Deterministic Max mocks; no native audio. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const verifier=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const boundary=verifier.indexOf('\ntest(');assert(boundary>0);
const {instrument,plain}=new Function('require','process','__dirname',verifier.slice(0,boundary)+'\nreturn {instrument,plain};')(
    require,{argv:['node','verify_auto_play.cjs',root]},__dirname);
const checks=[];
function check(name,body){try{body();checks.push({name,passed:true});}catch(error){checks.push({name,passed:false,error:error.stack});}}
function raw(id='auto-play'){
    const h=instrument();h.addObject('auto_play',0);
    const preference=h.named.auto_play,original=preference.message;
    preference.message=function(type,value,...rest){original.call(this,type,value,...rest);if((type==='int'||type==='float')&&typeof h.c.auto_play_changed==='function')h.c.auto_play_changed(value);};
    const bus=[],g={busy:0,initialized:true,restore_status:'success',snapshot:()=>JSON.stringify({tag:'current'}),
        validate_state:()=>'',resolve_state:s=>s,is_initialized(){return this.initialized;},
        restore_state(s){this.state=s;this.restore_status='success';this.busy=0;}};
    h.c.jsarguments=['oscillator_presets.js',id];h.c.messnamed=(...a)=>bus.push({at:h.now,args:a});
    h.c.Global=function(name){assert.equal(name,'dualosc_assets_'+id);return g;};
    return Object.assign(h,{bus,g,id});
}
function setup(engine=2,mode=0,extra={}){
    const h=raw();h.initialize(10);
    const state=h.state();Object.assign(state,{engine,mode},extra);h.c.writeValues(h.c.validate(state));h.flush();
    h.c.transport_stop();h.clear();h.bus.length=0;return h;
}
function next(h,key){const hi=h.c.schema[key][1];return (h.values[key]+1)%(hi+1);}
function selectMain(h,key,value=next(h,key)){h.named[key].message('int',value);return value;}
function accepted(h){return h.bus.filter(e=>e.args[0]===h.id+'-transport-output'&&e.args[1]==='int'&&e.args[2]===1);}
function quiet(h,label='unexpected delayed playback'){assert.equal(h.values.play,0,label);assert.equal(accepted(h).length,0,label);}
function begin(h,token=1){h.c.material_begin(token,'none');h.g.busy=1;h.c.materials_changed(0);}
function success(h,token=1){h.g.busy=0;h.c.materials_changed(1);h.c.material_success(token);}
function failure(h,token=1){h.g.busy=0;h.c.material_failure(token);h.c.materials_changed(1);}

check('The native menus route through the controller and Auto Play remains outside saved sound state',()=>{
    const patch=JSON.parse(fs.readFileSync(path.join(root,'Complex_Dual_Oscillator.maxpat'),'utf8')).patcher;
    const spec=JSON.parse(fs.readFileSync(path.join(root,'instrument_spec.json'),'utf8'));
    const boxes=patch.boxes.map(x=>x.box),lines=patch.lines.map(x=>x.patchline);
    const named=name=>{const box=boxes.find(b=>b.varname===name);assert(box,'Missing native control '+name);return box;};
    const outgoing=box=>lines.filter(l=>l.source[0]===box.id);
    const destinations=box=>outgoing(box).map(l=>boxes.find(b=>b.id===l.destination[0]));
    const controller=named('controller');
    for(const [name,command] of [['factory','factory_select'],['auto_play','auto_play_changed']]){
        const menu=named(name),routes=destinations(menu);assert.equal(routes.length,1,name+' bypasses the controller');
        assert.equal(outgoing(menu)[0].source[1],0);assert.equal(routes[0].text,'prepend '+command);
        assert.deepEqual(destinations(routes[0]).map(b=>b.id),[controller.id]);
    }
    for(const name of ['auto_play','play','gate']){
        const toggle=named(name);assert.equal(toggle.maxclass,'textbutton',name);assert.equal(toggle.mode,1);
        assert.equal(toggle.outputmode,1);assert.equal(toggle.numinlets,1);assert.equal(toggle.numoutlets,3);
        assert.deepEqual(toggle.outlettype,['','','int']);assert.equal(toggle.usegradient,0);assert.equal(toggle.usebgoncolor,1);
        assert.equal(toggle.presentation,1);assert.equal(toggle.parameter_enable,0);
    }
    for(const name of ['hit_button','panic_button']){assert.equal(named(name).maxclass,'live.text');assert.equal(named(name).mode,0);}
    assert(!Object.hasOwn(spec.schema,'auto_play'));assert(!Object.hasOwn(spec.defaults,'auto_play'));
    assert(spec.excluded_from_presets.includes('auto_play'));
    const startup=boxes.filter(b=>b.text==='init '+spec.startup_factory);assert.equal(startup.length,1);
    assert.deepEqual(destinations(startup[0]).map(b=>b.id),[controller.id]);
    assert(!boxes.some(b=>b.maxclass==='message'&&/^factory_select(?:\s|$)/.test(b.text||'')));
    const acceptedBus=named('accepted_playback');assert.equal(acceptedBus.text,'r #0-transport-output');
    assert.deepEqual(destinations(acceptedBus).map(b=>b.text).sort(),['pack 0. 35','sel 1']);
    const selector=destinations(acceptedBus).find(b=>b.text==='sel 1');
    const start=destinations(selector).find(b=>b.text==='start');assert(start);
    assert(destinations(start).some(b=>b.text==='dac~ 1 2'),'Accepted playback must start DSP');
});
check('Startup enables the Auto Play preference but never starts output or auditions a note',()=>{
    const h=raw();assert.equal(h.c.autoPlayReady,false);h.c.init(10);h.advance(49);assert.equal(h.values.play,0);
    h.flush();assert.equal(h.values.auto_play,1);assert.equal(h.values.play,0);assert.equal(h.c.autoPlayReady,true);
    assert.equal(h.named.auto_play.attributes.text,'AUTO PLAY ON');assert.equal(h.named.auto_play.attributes.texton,'AUTO PLAY ON');
    assert.deepEqual(h.named.auto_play.attributes.bgcolor,[.73,.90,.43,1]);assert.deepEqual(h.named.auto_play.attributes.bgoncolor,[.73,.90,.43,1]);
    assert.deepEqual(h.named.auto_play.attributes.textcolor,[.055,.065,.080,1]);assert.deepEqual(h.named.auto_play.attributes.textoncolor,[.055,.065,.080,1]);
    assert.equal(accepted(h).length,0);assert.deepEqual(h.outputs(3),[]);assert(!Object.hasOwn(h.state(),'auto_play'));
    h.named.auto_play.message('int',0);h.c.init(10);h.flush();assert.equal(h.values.auto_play,1);assert.equal(h.values.play,0);
    assert.equal(h.named.auto_play.attributes.text,'AUTO PLAY ON');assert.equal(h.named.auto_play.attributes.texton,'AUTO PLAY ON');
});
check('One thousand early native menu callbacks remain silent and initialization seeds the selection cache',()=>{
    const h=raw();h.values.play=0;assert.equal(h.c.autoPlayReady,false);
    for(let i=0;i<1000;i++){selectMain(h,'c_wave_a',i%4);selectMain(h,'a_model',i%16);}
    h.advance(1000);quiet(h);assert.equal(h.c.autoPlayPending,false);
    h.c.init(10);h.flush();quiet(h);assert.equal(h.c.autoPlayReady,true);
    const state=h.state();state.engine=0;h.c.writeValues(h.c.validate(state));h.flush();
    h.c.transport_stop();h.clear();h.bus.length=0;
    selectMain(h,'c_wave_a',h.values.c_wave_a);h.c.ui_changed('c_wave_a');h.flush();quiet(h,'Cache seed treated a repeated value as a new choice');
    selectMain(h,'c_wave_a');h.flush();assert.equal(h.values.play,1);
});
check('Material initialization completing after controller initialization never creates an audition request',()=>{
    const h=raw();h.g.busy=1;h.g.initialized=false;h.c.init(10);h.advance(300);quiet(h);
    h.g.busy=0;h.g.initialized=true;h.c.materials_changed(1);h.flush();quiet(h);assert.equal(h.c.autoPlayPending,false);
});
check('Factory selection starts Drone and Pulse only after the selected sound has settled',()=>{
    for(const mode of [0,2]){
        const h=setup(),index=h.c.factories.findIndex((_,i)=>h.c.factoryValues(i).mode===mode);assert(index>=0);
        const target=plain(h.c.factoryValues(index));h.c.factory_select(index);h.advance(49);quiet(h,'factory started before its duck/settle completed');
        h.advance(11);assert.equal(h.values.play,1);assert.equal(h.c.transitionPhase,'idle');assert.deepEqual(h.state(),target);
        assert.equal(accepted(h).length,1);assert.deepEqual(h.outputs(3),[],'Drone/Pulse must use their own articulation');
    }
});
check('Internal factory, complete parameter writes, metadata reflection and saved sounds remain stopped',()=>{
    const h=setup();h.c.factory(0);h.flush();quiet(h);
    const state=h.state();state.a_model=7;state.c_wave_a=3;state.engine=1;
    h.c.writeValues(h.c.validate(state));h.c.ui_changed();h.c.transport_query();h.flush();quiet(h);
    const document=h.document();document.parameters.engine=2;document.parameters.x_a_model=8;
    h.loadDocument(document);h.flush();quiet(h);assert.deepEqual(h.state(),document.parameters);
});
check('Each Coupled waveform and Plaits model menu auditions only the currently audible engine',()=>{
    for(const [engine,keys] of [[0,['c_wave_a','c_wave_b']],[1,['a_model','b_model']]])for(const key of keys){
        const h=setup(engine),before=h.state(),value=selectMain(h,key);h.advance(59);quiet(h);h.advance(1);
        assert.equal(h.values.play,1,key);assert.deepEqual(h.state(),{...before,[key]:value});
        const offline=setup(engine===0?1:0);selectMain(offline,key);offline.flush();quiet(offline,key+' changed an offline engine');
    }
});
check('Identical menu values and repeated metadata callbacks cannot restart a stopped oscillator',()=>{
    for(const key of ['c_wave_a','c_wave_b','a_model','b_model']){
        const h=setup(key.startsWith('c_')?0:1);selectMain(h,key,h.values[key]);h.c.ui_changed(key);h.flush();quiet(h);
        selectMain(h,key);h.flush();assert.equal(h.values.play,1);h.c.transport_stop();h.clear();h.bus.length=0;
        selectMain(h,key,h.values[key]);h.c.ui_changed(key);h.flush();quiet(h);
    }
});
check('Engine changes audition once while Core Motion and repeated current tabs remain navigation',()=>{
    for(const [from,page,to] of [[2,0,0],[0,2,1],[1,3,2]]){
        const h=setup(from);h.c.page(page);h.flush();assert.equal(h.values.engine,to);assert.equal(h.values.play,1);
        h.c.transport_stop();h.clear();h.bus.length=0;h.c.page(page);h.flush();quiet(h,'same engine tab restarted playback');
    }
    const h=setup(0);h.c.page(1);h.flush();quiet(h);assert.equal(h.c.currentPage,1);
});
check('Expanded A/B methods and their active waveform families audition after accepted transitions',()=>{
    const choices=[['model',1,null],['wave',3,0],['ensemble_wave',2,3],['pd_shape',2,4],['terrain_surface',3,5]];
    for(const side of ['a','b'])for(const [suffix,value,model] of choices){
        const h=setup(2,0,model===null?{}:{['x_'+side+'_model']:model}),key='x_'+side+'_'+suffix;
        const selected=value===h.values[key]?0:value,before=h.state();h.c.expanded_edit(key,selected);h.advance(49);quiet(h);
        h.flush();assert.equal(h.values.play,1,key);assert.deepEqual(h.state(),{...before,[key]:selected});
        h.c.transport_stop();h.clear();h.bus.length=0;h.c.expanded_edit(key,selected);h.flush();quiet(h,'same Expanded value restarted playback');
    }
});
check('Offline Expanded edits and hidden submode settings cannot start an unrelated sound',()=>{
    for(const engine of [0,1])for(const side of ['a','b']){
        const h=setup(engine);h.c.expanded_edit('x_'+side+'_model',8);h.flush();quiet(h);assert.equal(h.values.engine,engine);
    }
    for(const [suffix,wrongModel] of [['wave',1],['ensemble_wave',0],['pd_shape',1],['terrain_surface',0]]){
        const h=setup(2,0,{x_a_model:wrongModel});h.c.expanded_edit('x_a_'+suffix,1);h.flush();quiet(h,suffix+' ignored its owning method');
    }
});
check('Ordinary timbre, modulation and navigation edits keep a stopped sound stopped',()=>{
    const core=setup(0);core.named.c_fold_a.message('float',.4);core.flush();quiet(core);
    const plaits=setup(1);plaits.named.a_timbre.message('float',.3);plaits.flush();quiet(plaits);
    for(const key of ['x_a_position','x_a_navigation','x_a_level']){
        const h=setup(2);h.c.expanded_edit(key,key==='x_a_navigation'?1:.3);h.flush();quiet(h,key);
    }
});
check('Rapid factory and model changes coalesce to the latest intentional selection',()=>{
    const h=setup();h.c.factory_select(0);h.advance(10);h.c.factory_select(1);h.advance(10);h.c.factory_select(2);h.flush();
    assert.deepEqual(h.state(),plain(h.c.factoryValues(2)));assert.equal(h.values.play,1);assert.equal(accepted(h).length,1);
    const p=setup(1);selectMain(p,'a_model',1);p.advance(10);selectMain(p,'a_model',2);p.advance(10);selectMain(p,'a_model',3);p.flush();
    assert.equal(p.values.a_model,3);assert.equal(accepted(p).length,1);
});
check('Stop, Panic and Auto Play off cancel pending factory starts in the transition window',()=>{
    for(const [label,stop] of [['Stop',h=>h.c.transport_stop()],['main Stop',h=>h.named.play.message('int',0)],
        ['Panic',h=>h.c.panic()],['Auto Play off',h=>h.named.auto_play.message('int',0)]]){
        const h=setup();h.c.factory_select(0);h.advance(10);stop(h);h.flush();quiet(h,label);
    }
});
check('The main pending STOP button cancels both possible toggle values without accepting a DSP start',()=>{
    for(const busy of [false,true])for(const incoming of [0,1]){
        const h=setup();h.g.busy=busy?1:0;h.c.factory_select(0);h.advance(busy?200:10);
        quiet(h);assert.equal(h.c.autoPlayPending,true);assert.equal(h.named.play.attributes.text,'STOP');
        assert.match(h.labels.transport_status,/Auto Play.*waiting/i);
        h.named.play.message('int',incoming);assert.equal(h.c.autoPlayPending,false);quiet(h,'STOP was interpreted as PLAY');
        h.g.busy=0;if(busy)h.c.materials_changed(1);h.flush();quiet(h,'STOP allowed a delayed selection start');
        assert.equal(h.named.play.attributes.text,'PLAY');assert.equal(h.labels.transport_status,'Stopped');
    }
});
check('Auto Play off preserves current output, persists across factories and requires a new selection after enabling',()=>{
    const h=setup();h.c.expanded_command('play');h.named.auto_play.message('int',0);assert.equal(h.values.play,1);
    assert.equal(h.named.auto_play.attributes.text,'AUTO PLAY OFF');assert.equal(h.named.auto_play.attributes.texton,'AUTO PLAY OFF');
    assert.deepEqual(h.named.auto_play.attributes.bgcolor,[.22,.26,.29,1]);assert.deepEqual(h.named.auto_play.attributes.bgoncolor,[.22,.26,.29,1]);
    assert.deepEqual(h.named.auto_play.attributes.textcolor,[.93,.95,.95,1]);assert.deepEqual(h.named.auto_play.attributes.textoncolor,[.93,.95,.95,1]);
    h.c.transport_stop();h.clear();h.bus.length=0;h.c.factory_select(0);h.flush();quiet(h);assert.equal(h.values.auto_play,0);
    assert.equal(h.named.auto_play.attributes.text,'AUTO PLAY OFF');assert.equal(h.named.auto_play.attributes.texton,'AUTO PLAY OFF');
    h.named.auto_play.message('int',1);h.flush();quiet(h,'enabling Auto Play started audio without a selection');
    assert.equal(h.named.auto_play.attributes.text,'AUTO PLAY ON');assert.equal(h.named.auto_play.attributes.texton,'AUTO PLAY ON');
    selectMain(h,'c_wave_a');h.flush();assert.equal(h.values.play,1);
});
check('A pending selection waits for busy materials; generic readiness alone never authorizes playback',()=>{
    const h=setup();h.g.busy=1;h.c.factory_select(0);h.advance(300);quiet(h);
    h.g.busy=0;h.c.materials_changed(1);h.flush();assert.equal(h.values.play,1);assert.equal(accepted(h).length,1);
    const silent=setup();silent.g.busy=1;silent.g.busy=0;silent.c.materials_changed(1);silent.flush();quiet(silent);
});
check('A thirty-second selection timeout clears its pending UI and cannot revive when materials become ready',()=>{
    const h=setup();h.c.Date=class {getTime(){return h.now;}};h.g.busy=1;h.c.factory_select(0);
    for(let second=0;second<31;second++)h.advance(1000);
    quiet(h);assert.equal(h.c.autoPlayPending,false);assert.match(h.last(1),/Auto Play cancelled.*still updating/i);
    assert.match(h.labels.transport_status,/^Updating/,'Expired audition left its pending status visible');
    h.g.busy=0;h.c.materials_changed(1);h.flush();quiet(h);
    assert.equal(h.labels.transport_status,'Stopped');assert.equal(h.named.play.attributes.text,'PLAY');
});
check('Material operation identity, failure and Stop protect delayed selection requests',()=>{
    const h=setup();begin(h);h.c.factory_select(0);h.advance(200);h.c.material_success(99);quiet(h);assert(h.c.transportOperation);
    success(h);h.flush();assert.equal(h.values.play,1);
    for(const cancel of [h=>failure(h),h=>{h.c.transport_stop();success(h);},h=>{h.named.auto_play.message('int',0);success(h);},h=>{h.c.panic();success(h); }]){
        const a=setup();begin(a);a.c.factory_select(0);a.advance(200);cancel(a);a.flush();quiet(a);
    }
});
check('Initialization guards and internal write guards cannot leave a deferred audition behind',()=>{
    for(const guard of ['mutating','soundHistoryMuted']){
        const h=setup(0);h.c[guard]++;selectMain(h,'c_wave_a');h.c[guard]--;h.flush();quiet(h,guard);
    }
    const h=setup(0);h.c.autoPlayReady=false;selectMain(h,'c_wave_a');h.flush();quiet(h);
    h.c.autoPlayReady=true;h.c.materials_changed(1);h.flush();quiet(h,'initialization callback left an audition intent');
});
check('Rejected selections and failed parameter commits never start output',()=>{
    for(const action of [h=>h.c.factory_select(NaN),h=>h.c.factory_select(Infinity),h=>h.c.expanded_edit('x_a_model',NaN),h=>h.c.expanded_edit('x_missing',1)]){
        const h=setup();action(h);h.flush();quiet(h);
    }
    const h=setup(),object=h.named.a_model,send=object.message;let inject=true;
    object.message=function(...args){if(inject&&h.c.mutating){inject=false;throw Error('Injected accepted-value write failure');}return send.apply(this,args);};
    h.c.factory_select(0);h.flush();quiet(h);assert.equal(h.c.transitionPhase,'idle');assert.match(h.last(1),/could not be applied/i);
});
check('Saved loading, generic queues and scene morph supersede pending selection playback',()=>{
    for(const [label,action] of [['saved load',(h,document)=>h.loadDocument(document)],
        ['generic queue',(h,document)=>h.c.queueValues(h.c.validate(document.parameters),'programmatic target')],
        ['scene morph',h=>h.c.morph(.5)]]){
        const h=setup(),document=h.document();h.c.factory_select(0);h.advance(10);action(h,document);h.flush();quiet(h,label);
    }
});
check('Sound Undo and Redo cancel selection audition requests while restoring sound history',()=>{
    for(const redo of [false,true]){
        const h=setup(0);h.named.c_fold_a.message('float',.5);h.flush();
        if(redo){h.c.undo_sound();h.flush();}
        h.c.queueAutoPlaySelection();redo?h.c.redo_sound():h.c.undo_sound();h.flush();quiet(h,redo?'Redo':'Undo');
        assert.equal(h.values.c_fold_a,redo ? .5 : 0);
    }
});
check('Keys selection waits100ms after accepted DSP start, then uses a120ms preview gate at the saved note',()=>{
    const h=setup(1,1,{note:52}),before=h.state();selectMain(h,'a_model');h.advance(60);
    assert.equal(h.values.play,1);assert.deepEqual(h.outputs(3),[]);assert.equal(h.c.hitHeld,false);
    h.advance(99);assert.deepEqual(h.outputs(3),[]);h.advance(1);assert.deepEqual(h.outputs(3),['bang']);assert.equal(h.c.hitHeld,true);
    assert.equal(h.values.note,52);h.advance(119);assert.equal(h.c.hitHeld,true);h.advance(1);assert.equal(h.c.hitHeld,false);assert.equal(h.last(2),0);
    assert.deepEqual(h.state(),{...before,a_model:h.values.a_model});assert.equal(h.values.play,1);
});
check('Stop, Panic, preference off and later sound loading cancel the delayed Keys gate',()=>{
    for(const [label,action] of [['Stop',h=>h.c.transport_stop()],['Panic',h=>h.c.panic()],
        ['Auto Play off',h=>h.named.auto_play.message('int',0)],['saved load',h=>h.loadDocument(h.document())]]){
        const h=setup(1,1,{note:53});selectMain(h,'a_model');h.advance(60);assert.equal(h.values.play,1);
        h.advance(50);action(h);h.flush();assert.deepEqual(h.outputs(3),[],label+' allowed a delayed note');assert.equal(h.c.hitHeld,false);
    }
});
check('Keys preview retains MIDI pitch/velocity, held-note priority and manual HOLD',()=>{
    const h=setup(1,1);h.c.midi(65,72,1);h.c.manual_gate(1);const notes=plain(h.c.heldNotes),velocity=h.c.lastVelocity;h.clear();h.bus.length=0;
    selectMain(h,'a_model');h.flush();assert.equal(h.values.play,1);assert.deepEqual(plain(h.c.heldNotes),notes);
    assert.equal(h.values.note,65);assert.equal(h.c.lastVelocity,velocity);assert.equal(h.c.manualHeld,true);assert.equal(h.last(2),1);
    assert.deepEqual(h.outputs(3),['bang']);assert.equal(h.c.hitHeld,false);
});
check('External Keys gate ownership is retained without a fabricated preview note',()=>{
    const h=setup(1,1);h.c.external_input(1);h.clear();h.bus.length=0;selectMain(h,'a_model');h.flush();
    assert.equal(h.values.play,1);assert.equal(h.c.externalInput,true);assert.deepEqual(h.outputs(3),[]);assert.equal(h.c.hitHeld,false);
});
check('Instance deletion invalidates pending starts and delayed Keys notes',()=>{
    for(const started of [false,true]){
        const h=setup(1,1);selectMain(h,'a_model');if(started)h.advance(60);h.c.notifydeleted();const events=h.events.length,bus=h.bus.length;
        h.flush();assert.equal(h.events.length,events);assert.equal(h.bus.length,bus);
    }
});

const failures=checks.filter(c=>!c.passed);
console.log(JSON.stringify({status:failures.length?'failed':'passed',scope:'Selection Auto Play under deterministic Max API mocks; no native DSP/audio execution.',
    checks,checks_passed:checks.length-failures.length,checks_total:checks.length,
    source_sha256:Object.fromEntries(['oscillator_presets.js','source/controller_body.js','source/verify_auto_play.cjs'].map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))},null,2));
if(failures.length)process.exitCode=1;
