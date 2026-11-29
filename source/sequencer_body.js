/* Audio-engine sequencer adapter. Gen~ owns all musical state/deadlines.
 * JavaScript accepts commands and samples telemetry for UI/diagnostics only.
 * Runtime note/gate/lanes never write stored sound parameters.
 */
var sequencerState = {running:false,epoch:0,tick:0,step:0,index:-1,nextIndex:0,
    note:48,gate:0,velocity:1,lanes:[0,0],token:0,status:'Stopped',previousVelocity:1,
    phase:0,intervalSamples:0};
var sequencerEvents = [];
var sequencerEditInternal = 0;
var sequencerTransportStarting = 0;
var sequencerSettingsCache = null;

// Native controls remain authoritative. Cache their accepted settings between
// edits so musical deadlines do not traverse 106 native widgets or rebuild the
// editor. A full reflection/query always refreshes this cache from the controls.
function sequencerInvalidateSettings() { sequencerSettingsCache=null; }
function sequencerSettings() {
    if(sequencerSettingsCache)return sequencerSettingsCache;
    var values={};for(var i=0;i<sequencerParameters.length;i++) {
        var key=sequencerParameters[i];values[key]=sanitize(key,Number(uiValue(key)));
    }
    sequencerSettingsCache=values;return values;
}

function sequencerRecord(event, extra) {
    var s=sequencerState,entry={event:event,at_ms:new Date().getTime(),epoch:s.epoch,
        tick:s.tick,step:s.step,note:s.note,gate:s.gate,velocity:s.velocity,lanes:s.lanes.slice()};
    if(extra)for(var key in extra)if(own(extra,key))entry[key]=extra[key];
    sequencerEvents.push(entry);if(sequencerEvents.length>256)sequencerEvents.shift();
}
function sequencerClock() { outlet(5,arrayfromargs(arguments)); }
function sequencerSignal(name,value) {
    outlet(6,[String(name),Number(value)]);
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined')
        messnamed(String(jsarguments[1])+'-sequencer-signal',String(name),Number(value));
}
function sequencerParametersSnapshot() {
    return clone(sequencerSettings());
}
function sequencerSnapshot(withEvents) {
    var s=sequencerState;
    var result={version:'0.12.0',running:s.running,enabled:uiValue('seq_enabled')>0,
        step:s.step,tick:s.tick,epoch:s.epoch,note:s.note,gate:s.gate,velocity:s.velocity,
        lanes:s.lanes.slice(),status:s.status,articulation:Math.round(uiValue('mode'))===0?'Drone':'Gated',
        articulation_help:Math.round(uiValue('mode'))===0?'Drone holds the tone through rests; pitch and modulation lanes advance.':'Step notes, rests, ties and gates replace the Pulse clock; MIDI/HOLD/HIT take over.',
        parameters:sequencerParametersSnapshot()};
    if(withEvents)result.events=sequencerEvents.slice();return result;
}
function sequencer_reflect() {
    if(!transportAlive)return;
    sequencerInvalidateSettings();
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined')
        messnamed(String(jsarguments[1])+'-sequencer-ui','state',JSON.stringify(sequencerSnapshot(false)));
}
function sequencer_progress() {
    if(!transportAlive||typeof messnamed!=='function'||typeof jsarguments==='undefined')return;
    var s=sequencerState;
    messnamed(String(jsarguments[1])+'-sequencer-ui','progress',JSON.stringify({version:'0.12.0',
        running:s.running,step:s.step,tick:s.tick,epoch:s.epoch,note:s.note,gate:s.gate,
        velocity:s.velocity,lanes:s.lanes.slice(),status:s.status}));
}
function sequencer_query(replyBus,token) {
    sequencer_reflect();
    var result=JSON.stringify(sequencerSnapshot(true));
    if(replyBus&&typeof messnamed==='function')messnamed(String(replyBus),'sequencer_state',String(token||''),result);
    return result;
}
function sequencerHalt(reason) {
    var s=sequencerState;if(!s.running)return false;
    s.running=false;s.gate=0;s.step=0;s.index=-1;s.tick=0;s.phase=0;s.intervalSamples=0;s.lanes=[0,0];s.epoch++;s.token++;
    sequencerClock('run',0,s.epoch,uiValue('note'));
    sequencerSignal('seq_lane1',0);sequencerSignal('seq_lane2',0);sequencerSignal('seq_active',0);
    emitVelocity(s.previousVelocity);emitGate();
    s.status=String(reason||'Stopped');sequencerRecord('stop',{reason:s.status});sequencer_reflect();
    refreshControlContext();return true;
}
function sequencer_stop() {
    if(!sequencerState.running)return false;
    transportWrite(0);
    var wasRunning=sequencerHalt('Stopped');
    if(wasRunning)transportRequest(0);
    return wasRunning;
}
function sequencer_panic() { panic();return true; }
function sequencerReset() {
    sequencerHalt('Stopped');
    sequencerClock('run',0,sequencerState.epoch,uiValue('note'));
    sequencerSignal('seq_active',0);sequencerSignal('seq_lane1',0);sequencerSignal('seq_lane2',0);
    sequencer_reflect();
}
function sequencer_start() {
    var s=sequencerState;
    if(s.running)return true;
    var unavailable=!transportAlive||transitionPhase!=='idle'||transportUpdating()||externalInput||
        heldNotes.length||manualHeld||hitHeld||frameAudition||
        (typeof speechPhraseRunning!=='undefined'&&speechPhraseRunning);
    if(unavailable){s.status='Release MIDI/HOLD/HIT and finish edits or auditions before starting.';sequencer_reflect();notify(s.status);return false;}
    if(uiValue('seq_enabled')<=0)setControl('seq_enabled',1);
    s.previousVelocity=lastVelocity;s.running=true;s.epoch++;s.tick=0;s.step=0;s.index=-1;
    s.gate=0;s.note=uiValue('note');s.velocity=1;s.lanes=[0,0];s.phase=0;s.intervalSamples=0;s.token++;
    s.status='Running';
    // Prepare articulation while the audio clock remains stopped. In saved
    // Pulse mode, PLAY must never briefly start the old Pulse clock before
    // its Keys override arrives. The first Gen note starts only after PLAY.
    sequencerClock('arm',1,s.epoch,s.note);
    emitGate();emitVelocity(1);
    sequencerTransportStarting++;
    try { transportRequest(1); }
    catch(error) { sequencerHalt('Start failed');notify('Sequencer start failed: '+error.message);return false; }
    finally { sequencerTransportStarting--; }
    if(uiValue('play')<=0){sequencerHalt('Start canceled');return false;}
    // Native unpack sends base note and epoch before active. A changed epoch
    // resets Gen even if OFF/ON messages coalesce within one MSP vector.
    sequencerClock('run',1,s.epoch,s.note);
    sequencerSignal('seq_note',s.note);sequencerSignal('seq_active',1);
    sequencerRecord('start');refreshControlContext();sequencer_reflect();return true;
}
// Rejected legacy callbacks cannot advance or release the audio engine.
function sequencer_tick() { return false; }
function sequencer_gate_off() { return false; }
function sequencer_telemetry(note,gate,trigger,velocity,lane1,lane2,active,step,tickCount,phase,intervalSamples,epoch) {
    var s=sequencerState,values=[note,gate,trigger,velocity,lane1,lane2,active,step,tickCount,phase,intervalSamples,epoch];
    for(var i=0;i<values.length;i++)if(!isFinite(Number(values[i])))return false;
    if(!s.running||Number(epoch)!==s.epoch||Number(active)!==1||(Number(trigger)!==0&&Number(trigger)!==1))return false;
    note=Number(note);gate=Number(gate);velocity=Number(velocity);step=Number(step);tickCount=Number(tickCount);
    phase=Number(phase);intervalSamples=Number(intervalSamples);lane1=Number(lane1);lane2=Number(lane2);
    if(note<12||note>108||gate<0||gate>1||velocity<0||velocity>1||Math.abs(lane1)>1||Math.abs(lane2)>1||
        step<1||step>16||step!==Math.floor(step)||tickCount<1||tickCount!==Math.floor(tickCount)||
        (phase!==0&&phase!==1)||intervalSamples<1||intervalSamples!==Math.floor(intervalSamples))return false;
    var changed=s.tick!==tickCount||s.step!==step||s.gate!==gate||s.note!==note||
        s.velocity!==velocity||s.lanes[0]!==lane1||s.lanes[1]!==lane2;
    s.tick=tickCount;s.step=step;s.index=step-1;s.note=note;s.gate=gate;s.velocity=velocity;
    s.lanes=[lane1,lane2];s.phase=phase;s.intervalSamples=intervalSamples;
    if(changed){sequencerRecord('telemetry',{source:'audio-engine observation',native_phase:phase,interval_samples:intervalSamples});sequencer_progress();}
    // No musical signal, native run command, or stored control is emitted here.
    return true;
}
function sequencer_parameter_changed(key) {
    sequencerInvalidateSettings();
    if(key==='seq_enabled'&&uiValue(key)<=0)sequencerHalt('Disabled');
    if(!mutating&&!sequencerEditInternal){
        if(/^seq_enabled$|^seq_lane[12]_(target|amount)$/.test(String(key)))refreshControlContext();
        sequencer_reflect();
    }
}
function sequencer_edit(key,value) {
    key=String(key);if(sequencerParameters.indexOf(key)<0)return false;
    try{
        var next=sanitize(key,Number(value));
        sequencerEditInternal++;
        try{setControl(key,next);}finally{sequencerEditInternal--;}
        // Canonical hidden control feedback normally calls this too. Repeating
        // the reflection is harmless and also supports programmatic clients.
        sequencer_parameter_changed(key);return true;
    }catch(error){notify('Sequencer edit failed: '+error.message);return false;}
}

// Generic accepted proxies for the new Perform panel. Parent controls retain
// their existing context, DSP and history wiring; no child writes saved state.
function panel_edit(key,value) {
    key=String(key);if(!own(schema,key))return false;
    if(key.indexOf('seq_')===0)return sequencer_edit(key,value);
    if(key.indexOf('gm_')===0){global_edit(key,value);return true;}
    if(key.indexOf('x_')===0){expanded_edit(key,value);return true;}
    try{
        var next=sanitize(key,Number(value));
        if(next===uiValue(key))return true;
        var audition=key==='engine'||key==='a_model'||key==='b_model'||key==='c_wave_a'||key==='c_wave_b';
        if(schema[key][2]){
            var values=pendingValues?clone(pendingValues):capture();values[key]=next;
            queueValues(values,'Panel control updated.',null,null,soundHistoryPlanned(key));
            if(audition)queueAutoPlaySelection();
        }else setControl(key,next);
        return true;
    }catch(error){notify('Panel edit failed: '+error.message);return false;}
}
function panel_query() {
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined'){
        var bus=String(jsarguments[1])+'-panel-state';
        for(var key in schema)if(own(schema,key))messnamed(bus,'context',key,uiValue(key));
        messnamed(bus,'context','play',uiValue('play'));messnamed(bus,'context','master',uiValue('master'));
        messnamed(bus,'context','gate',uiValue('gate'));messnamed(bus,'context','auto_play',uiValue('auto_play'));
        messnamed(bus,'context','effective_mode',performanceMode());
    }
    sequencer_reflect();transport_query();
}
