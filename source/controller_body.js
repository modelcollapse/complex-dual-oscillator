var host = this;
var mutating = 0;
var pageGroups = [[], [], [], [], []];
var currentPage = 0;
var panelView = 0;
var sceneA = null;
var sceneB = null;
var sceneMaterialsA = null;
var sceneMaterialsB = null;
var pendingMaterials = null;
var activeMaterialsSignature = '';
var heldNotes = [];
var manualHeld = false;
var hitHeld = false;
var hitTask = null;
var hitGeneration = 0;
var lastVelocity = 1.0;
var lastGate = 0;
var applyTask = null;
var releaseTask = null;
var transitionPhase = 'idle';
var transitionGeneration = 0;
var pendingValues = null;
var pendingMessage = '';
var pendingScenes = null;
var uiContextCache = {};
var controlObjectCache = {};
var externalInput = false;
var materialRestoreSignature = null;
var materialWaitStarted = 0;
// Playback belongs to this parent. Material callbacks carry operation identity;
// generic ready notifications never authorize starting the output.
var transportInternal = 0, transportEpoch = 0, transportLastToken = 0;
var transportOperation = null, transportAlive = true;
var transportEngineReflected = null;
var soundUndoStack = [], soundRedoStack = [], soundObserved = null;
var soundGesture = null, soundHistoryTask = null, soundHistoryGeneration = 0;
var soundHistoryMuted = 0, pendingSoundHistory = null;
var SOUND_HISTORY_LIMIT = 32;
var frameAudition = null;
var plaitsEffectiveH = {}, plaitsWordState = {a:0,b:0}, speechConfigured = {};
var plaitsBankObserved = {}, speechBridgeOn = {a:false,b:false};
var speechContextTask = null;
var plaitsEffectiveM = {}, speechEffective = {}, speechBaseBanks = {}, speechMenuCache = {};
var speechAuditionTask = null, speechAuditionGeneration = 0, speechAuditionHitGeneration = null;
var speechCommandInternal = 0, speechCancelling = false;
var warpsBeforeFreeze = 6;
// A selection is an explicit audition request. Startup, preset decoding,
// recovery, scene interpolation and reflected controls never create one.
var autoPlayReady = false, autoPlayTask = null, autoPlayHitTask = null;
var autoPlayGeneration = 0, autoPlayPending = false, autoPlaySelections = {};

function cancelAutoPlaySelection() {
    autoPlayGeneration++;
    cancelTask(autoPlayTask); cancelTask(autoPlayHitTask);
    autoPlayTask = null; autoPlayHitTask = null; autoPlayPending = false;
}
function autoPlayReflect() {
    var on = uiValue('auto_play') > 0;
    var label = on ? 'AUTO PLAY ON' : 'AUTO PLAY OFF';
    uiMessage('auto_play', 'text', [label], false);
    uiMessage('auto_play', 'texton', [label], false);
    var background = on ? [0.73, 0.90, 0.43, 1.0] : [0.22, 0.26, 0.29, 1.0];
    var foreground = on ? [0.055, 0.065, 0.080, 1.0] : [0.93, 0.95, 0.95, 1.0];
    uiMessage('auto_play', 'bgcolor', background, false);
    uiMessage('auto_play', 'bgoncolor', background, false);
    uiMessage('auto_play', 'textcolor', foreground, false);
    uiMessage('auto_play', 'textoncolor', foreground, false);
}
function auto_play_changed(value) {
    if (Number(value) <= 0) { speechInterrupt('Auto Play off'); cancelAutoPlaySelection(); transportReflect(); }
    autoPlayReflect();
}
function queueAutoPlaySelection() {
    speechInterrupt('New sound selection');
    cancelAutoPlaySelection();
    if (!autoPlayReady || !transportAlive || uiValue('auto_play') <= 0) return;
    var generation = autoPlayGeneration, epoch = transportEpoch, started = new Date().getTime();
    autoPlayPending = true;
    transportReflect();
    function attempt() {
        autoPlayTask = null;
        if (!transportAlive || generation !== autoPlayGeneration || epoch !== transportEpoch || uiValue('auto_play') <= 0) return;
        if (transitionPhase !== 'idle' || transportUpdating()) {
            if (new Date().getTime() - started > 30000) {
                cancelAutoPlaySelection();
                transportReflect();
                notify('Auto Play cancelled: the sound is still updating.'); return;
            }
            autoPlayTask = scheduleOnce(attempt, 25); return;
        }
        autoPlayPending = false;
        transportRequest(1);
        // Accepted playback starts DSP and ramps its output for 35ms. Trigger
        // Keys afterwards, preserving the saved pitch, MIDI notes and HOLD.
        if (uiValue('play') > 0 && Math.round(uiValue('mode')) === 1) {
            var previewGeneration = autoPlayGeneration, hitEpoch = transportEpoch;
            autoPlayHitTask = scheduleOnce(function () {
                autoPlayHitTask = null;
                if (transportAlive && previewGeneration === autoPlayGeneration && hitEpoch === transportEpoch &&
                    uiValue('auto_play') > 0 && uiValue('play') > 0 && Math.round(uiValue('mode')) === 1) hit();
            }, 100);
        }
    }
    autoPlayTask = scheduleOnce(attempt, 60);
}
function expandedVoiceSelection(key) {
    if (Math.round(uiValue('engine')) !== 2) return false;
    var match = /^x_([ab])_(model|wave|ensemble_wave|pd_shape|terrain_surface)$/.exec(key);
    if (!match) return false;
    if (match[2] === 'model') return true;
    var modes = {wave:0, ensemble_wave:3, pd_shape:4, terrain_surface:5};
    return Math.round(uiValue('x_'+match[1]+'_model')) === modes[match[2]];
}

function motionMayMove(key) {
    if (uiValue('seq_enabled') !== 0) for (var lane=1;lane<=2;lane++) {
        var prefix='seq_lane'+lane+'_', destination=globalTargets[Math.round(uiValue(prefix+'target'))];
        if (destination && destination.key===key && uiValue(prefix+'amount')!==0) return true;
    }
    if (uiValue('gm_bypass') !== 0) return false;
    for (var i=1;i<=globalRouteCount;i++) {
        var stem='gm_route'+i+'_', target=globalTargets[Math.round(uiValue(stem+'target'))];
        if (target && target.key===key && uiValue(stem+'enabled')!==0 && uiValue(stem+'amount')!==0) return true;
    }
    return false;
}

function speechInternal(callback) {
    speechCommandInternal++;
    try { return callback(); }
    finally { speechCommandInternal--; }
}
function speechInterrupt(reason) {
    if (speechCommandInternal || speechCancelling || (typeof speechPhraseInternal !== 'undefined' && speechPhraseInternal > 0)) return;
    speechCancelling = true;
    try {
        cancelSpeechAudition();
        if (typeof cancelSpeechPhrase === 'function') cancelSpeechPhrase(String(reason || 'Sound changed'));
    } finally { speechCancelling = false; }
}
function cancelSpeechAudition() {
    var pending=!!speechAuditionTask;
    speechAuditionGeneration++;
    cancelTask(speechAuditionTask); speechAuditionTask = null;
    if (speechAuditionHitGeneration !== null && speechAuditionHitGeneration === hitGeneration) {
        cancelHit(); emitGate();
    }
    speechAuditionHitGeneration = null;
    if(pending && transportAlive)transportReflect();
}
function speechSide(side) { return side === 'a' || side === 'b'; }
function performanceMode() { var mode=Math.round(uiValue('mode'));return typeof sequencerState!=='undefined'&&sequencerState.running&&mode>0 ? 1 : mode; }
function speechTriggered(side) { return speechCatalogTriggered(performanceMode(), uiValue(side+'_speech_words')); }
function speechBaseValue(side, suffix) {
    var key = side+'_'+suffix;
    return pendingValues && own(pendingValues,key) ? pendingValues[key] : uiValue(key);
}
function speechBaseSelection(side) {
    var bank=speechCatalogBankIndex(speechBaseValue(side,'harmonics'),own(speechBaseBanks,side) ? speechBaseBanks[side] : -1);
    speechBaseBanks[side]=bank;
    return {bank:bank,word:speechCatalogWordIndex(bank,speechBaseValue(side,'morph'),speechTriggered(side))};
}
function speechMenu(name, labels, value) {
    var object=control(name,false);if(!object)return;
    var signature=JSON.stringify(labels),cached=speechMenuCache[name];
    if(!cached || cached.object!==object || cached.signature!==signature) {
        object.message('clear');
        for(var i=0;i<labels.length;i++)object.message('append',String(labels[i]));
        speechMenuCache[name]={object:object,signature:signature};
    }
    object.message('set',value);
}
function speechWordMotion(side) {
    return motionMayMove(side+'_harmonics') || motionMayMove(side+'_morph') ||
        (uiValue(side+'_depth')!==0 && (Math.round(uiValue(side+'_target'))===0 || Math.round(uiValue(side+'_target'))===2));
}
function refreshSpeechBrowser(side) {
    var selected=Math.round(uiValue(side+'_model'))===7,baseSelection=speechBaseSelection(side),bank=speechCatalogBank(baseSelection.bank);
    var banks=[],words=[],i;
    for(i=0;i<speechCatalog.banks.length;i++)banks.push(speechCatalog.banks[i].label);
    if(bank)for(i=0;i<bank.words.length;i++)words.push(bank.words[i].label);
    else words.push('Choose a word bank');
    speechMenu(side+'_speech_bank',banks,selected ? baseSelection.bank : -1);
    speechMenu(side+'_speech_word',words,selected && bank ? baseSelection.word : -1);
    uiBoxActive(side+'_speech_bank',selected);
    uiBoxActive(side+'_speech_word',selected && !!bank);
    uiBoxActive(side+'_speech_prev',selected && !!bank);
    uiBoxActive(side+'_speech_next',selected && !!bank);
    var triggered=speechTriggered(side),audible=Math.round(uiValue('engine'))===1;
    uiBoxActive(side+'_speech_hit',selected && !!bank && triggered && audible && !externalInput);
    uiLabel(side+'_speech_word_label',triggered ? 'BASE WORD' : 'SCAN TARGET');
    var word=bank && speechCatalogWord(baseSelection.bank,baseSelection.word),motion=speechWordMotion(side);
    var note=!selected ? 'Select Speech to browse the fixed vocabulary.' : !bank ? 'Voice is in a vowel / blend family. Choose a bank for named words.' :
        triggered ? bank.label+' · '+(baseSelection.word+1)+'/'+bank.words.length+' · '+word.label :
        bank.label+' · '+word.label+' frame region; Keys / Pulse plays whole words.';
    if(selected && bank && !audible)note+=' · Plaits is offline.';
    uiLabel(side+'_speech_browser_note',note);
    var liveBank=speechBank(side),liveMorph=own(plaitsEffectiveM,side) ? plaitsEffectiveM[side] : uiValue(side+'_morph');
    var liveIndex=speechCatalogWordIndex(liveBank,liveMorph,triggered),liveWord=speechCatalogWord(liveBank,liveIndex);
    var liveNote=!selected ? '' : !audible ? 'Plaits offline · named menus are base targets.' :
        !speechBridgeOn[side] ? (triggered ? 'Direct word CV · named menu is the base target.' : 'Live frame CV scan · named menu is the base target.') :
        liveWord ? 'Live target: '+liveWord.label+(motion ? ' · word motion active' : '') : 'Live target: vowel / phoneme family';
    uiLabel(side+'_speech_live_note',liveNote);
    uiHint(side+'_speech_hit',triggered ? 'Audition this source’s current word through the shared mix. Motion and the shared amplitude envelope remain active.' : 'Whole-word HIT needs Keys or Pulse; Drone scans word frames.');
}
function speechApplyWord(side, bankIndex, wordIndex, history) {
    var bank=speechCatalogBank(bankIndex),morph=speechCatalogMorph(bankIndex,wordIndex,speechTriggered(side));
    if(!speechSide(side)||!bank||morph===null)return false;
    if(Math.round(speechBaseValue(side,'model'))!==7){notify('Select Speech on source '+side.toUpperCase()+' first.');return false;}
    var before=pendingValues ? clone(pendingValues) : capture();
    if(before[side+'_harmonics']===bank.harmonics && before[side+'_morph']===morph)return false;
    speechInterrupt('Speech word selection');
    if(history)soundHistoryFlush();
    if(history)mutating++;else soundHistoryMuted++;
    try { setControl(side+'_harmonics',bank.harmonics);setControl(side+'_morph',morph); }
    finally { if(history)mutating--;else soundHistoryMuted--; }
    if(pendingValues) {
        if(history && (!pendingSoundHistory || pendingSoundHistory.kind!=='edit'))pendingSoundHistory={kind:'edit',before:before,key:'speech_'+side};
    } else if(history)soundHistoryApplied(capture(),{kind:'edit',before:before,key:'speech_'+side});
    else if(soundObserved) {
        // Performed words follow the same baseline policy as MIDI pitch:
        // update live H/M without erasing Undo/Redo or adding one edit per word.
        for(var pi=0;pi<2;pi++){
            var performed=side+'_'+(pi?'morph':'harmonics');
            soundObserved[performed]=uiValue(performed);
            if(soundGesture){soundGesture.before[performed]=uiValue(performed);if(soundGesture.after)soundGesture.after[performed]=uiValue(performed);}
            if(pendingSoundHistory && pendingSoundHistory.kind==='edit')pendingSoundHistory.before[performed]=uiValue(performed);
        }
    }
    refreshControlContext();
    return true;
}
function speechDuration(side,bank,word) {
    var advanced=uiValue(side+'_speech_words')!==0 && performanceMode()!==0;
    var baseSpeed=uiValue(side+'_speech_speed');
    var speed=advanced && own(speechEffective,side) && speechEffective[side].baseSpeed===baseSpeed ? speechEffective[side].speed : baseSpeed;
    var result=speechCatalogDurationMs(bank,word,advanced ? speed : 0,uiValue(side+'_timbre'));
    return result===null || !isFinite(result) ? 120 : Math.max(120,Math.min(30000,result+80));
}
function scheduleSpeechAudition(side,options) {
    options=options || {};
    sequencerHalt('Speech audition');
    cancelSpeechAudition();
    var generation=speechAuditionGeneration,started=new Date().getTime();
    function valid() { return transportAlive && generation===speechAuditionGeneration && (!options.automatic || uiValue('auto_play')>0); }
    function trigger() {
        speechAuditionTask=null;
        if(!valid())return;
        if(transitionPhase!=='idle'||transportUpdating()){wait();return;}
        if(Math.round(uiValue('engine'))!==1 || Math.round(uiValue(side+'_model'))!==7 || uiValue('play')<=0 || externalInput)return;
        var selection=speechBaseSelection(side),duration=speechDuration(side,selection.bank,selection.word),hitId=null;
        if(options.trigger!==false)hitId=speechInternal(function(){return hit(duration);});
        speechAuditionHitGeneration=hitId;
        transportReflect();
        if(typeof options.done==='function')options.done({side:side,bank:selection.bank,word:selection.word,
            globalWordId:speechCatalogWordId(selection.bank,selection.word),duration_ms:duration,hit_generation:hitId,triggered_at:new Date().getTime()});
    }
    function wait() {
        speechAuditionTask=null;
        if(!valid())return;
        if(new Date().getTime()-started>30000){cancelSpeechAudition();notify('Speech audition cancelled: the sound is still updating.');transportReflect();return;}
        if(transitionPhase!=='idle'||transportUpdating()){speechAuditionTask=scheduleOnce(wait,25);return;}
        if(options.startPlayback && uiValue('play')<=0)speechInternal(function(){transportRequest(1);});
        if(uiValue('play')<=0)return;
        // The external smooths its pots. Let DSP run after the accepted writes
        // before the trigger chooses a discrete word boundary.
        speechAuditionTask=scheduleOnce(trigger,300);
        transportReflect();
    }
    speechAuditionTask=scheduleOnce(wait,25);
    transportReflect();
}
function speechSelected(side) {
    if(!speechSide(side))return;
    if(autoPlayReady && Math.round(uiValue('engine'))===1 && uiValue('auto_play')>0)
        scheduleSpeechAudition(side,{automatic:true,startPlayback:true,trigger:Math.round(uiValue('mode'))===1});
}
function speech_bank_select(side,index) {
    if(mutating || soundHistoryMuted)return;
    side=String(side);index=Number(index);var bank=speechCatalogBank(index);
    if(!speechSide(side)||!bank)return;
    if(speechApplyWord(side,index,0,true))speechSelected(side);
}
function speech_word_select(side,index) {
    if(mutating || soundHistoryMuted)return;
    side=String(side);index=Number(index);if(!speechSide(side))return;
    var selection=speechBaseSelection(side);
    if(!speechCatalogWord(selection.bank,index))return;
    if(speechApplyWord(side,selection.bank,index,true))speechSelected(side);
}
function speech_word_step(side,delta) {
    side=String(side);delta=Number(delta);if(!speechSide(side)||(delta!==1&&delta!==-1))return;
    var selection=speechBaseSelection(side),bank=speechCatalogBank(selection.bank);if(!bank)return;
    speech_word_select(side,(selection.word+delta+bank.words.length)%bank.words.length);
}
function speech_audition(side) {
    side=String(side);if(!speechSide(side))return;
    speechInterrupt('Manual Speech HIT');
    var selection=speechBaseSelection(side);
    if(Math.round(uiValue('engine'))!==1 || Math.round(uiValue(side+'_model'))!==7 || !speechCatalogWord(selection.bank,selection.word) || !speechTriggered(side) || externalInput){
        notify('Word HIT needs audible Plaits Speech, a word bank, and Keys or Pulse mode.');return;
    }
    scheduleSpeechAudition(side,{startPlayback:true});
}
function speech_phrase_step_audition(side,globalWordId,done) {
    side=String(side);var selection=speechCatalogWordById(globalWordId);
    if(!speechSide(side)||!selection || Math.round(uiValue('engine'))!==1 || Math.round(uiValue(side+'_model'))!==7 ||
        Math.round(uiValue('mode'))!==1 || uiValue(side+'_speech_words')===0 || externalInput || uiValue('play')<=0)return false;
    speechInternal(function(){speechApplyWord(side,selection.bank,selection.index,false);});
    scheduleSpeechAudition(side,{done:done});
    return true;
}

function speechBank(side) {
    if (Math.round(uiValue(side+'_model'))!==7) return -1;
    var h=own(plaitsEffectiveH,side) ? plaitsEffectiveH[side] : uiValue(side+'_harmonics');
    if (h<=1/3) return -1;
    var value=(h*6-2)*0.275*6-0.5, previous=plaitsWordState[side]||0;
    var q=Math.max(0,Math.min(5,Math.floor(value+(value>previous ? -0.1 : 0.1)+0.5)));
    plaitsWordState[side]=q;
    return q-1;
}

function configureSpeech(side) {
    var model=Math.round(uiValue(side+'_model')), mode=performanceMode();
    var advanced=model===7 && uiValue(side+'_speech_words')!==0 && mode!==0;
    speechBridgeOn[side]=advanced && Math.round(uiValue('engine'))===1;
    var bank=speechBank(side), word=advanced && bank>=0;
    var effective=speechEffective[side];
    var baseSpeed=uiValue(side+'_speech_speed'),baseProsody=uiValue(side+'_speech_prosody');
    var freq=word ? (effective && effective.baseProsody===baseProsody ? effective.prosody : baseProsody) : 0;
    var morph=advanced ? (word ? (effective && effective.baseSpeed===baseSpeed ? effective.speed : baseSpeed) : 0) : 1;
    var signature=[advanced,freq,morph].join('|'), object=control('engine_'+side,false);
    if (object && speechConfigured[side]!==signature) {
        object.message('freq_mod',freq);object.message('morph_mod',morph);
        speechConfigured[side]=signature;
    }
    var baseColour=uiValue(side+'_lpg_colour');
    var colour=effective && effective.baseColour===baseColour ? effective.colour : baseColour;
    if(object && speechConfigured[side+':colour']!==colour){object.message('lpg_colour',colour);speechConfigured[side+':colour']=colour;}
    return {advanced:advanced,word:word,bank:bank};
}

function plaits_harmonics(side,value) {
    side=String(side);if (side!=='a' && side!=='b') return;
    if (Math.round(uiValue(side+'_model'))!==7 || Math.round(uiValue('engine'))!==1) return;
    plaitsEffectiveH[side]=Math.max(0,Math.min(1,Number(value)||0));
    var bank=speechBank(side);
    // Most samples stay in one family. Only a semantic transition needs to
    // inspect the complete UI or reconfigure speed/prosody and LPG metadata.
    if (plaitsBankObserved[side]!==bank) {
        plaitsBankObserved[side]=bank;
        configureSpeech(side);
        // Audio-relevant word controls update immediately; visible metadata
        // follows at most 30 times/sec when a fast LFO crosses word banks.
        if (!speechContextTask) speechContextTask=scheduleOnce(function(){
            speechContextTask=null;
            if (transportAlive) refreshControlContext();
        },33);
    }
}

function plaits_morph(side,value) {
    side=String(side);
    if ((side!=='a' && side!=='b') || !speechBridgeOn[side]) return;
    value=Math.max(0,Math.min(1,Number(value)||0));
    if(plaitsEffectiveM[side]===value)return;
    plaitsEffectiveM[side]=value;
    var object=control('engine_'+side,false);
    if (object) object.message('morph',value);
    if(!speechContextTask)speechContextTask=scheduleOnce(function(){speechContextTask=null;if(transportAlive){refreshSpeechBrowser('a');refreshSpeechBrowser('b');}},33);
}

function plaits_speech_mod(side,speed,prosody,colour) {
    side=String(side);speed=Number(speed);prosody=Number(prosody);colour=Number(colour);
    if(!speechSide(side)||!isFinite(speed)||!isFinite(prosody)||!isFinite(colour))return;
    speechEffective[side]={speed:Math.max(-1,Math.min(1,speed)),prosody:Math.max(-1,Math.min(1,prosody)),colour:Math.max(0,Math.min(1,colour)),
        baseSpeed:uiValue(side+'_speech_speed'),baseProsody:uiValue(side+'_speech_prosody'),baseColour:uiValue(side+'_lpg_colour')};
    configureSpeech(side);
}
function plaits_speech_mod_active(side,value) {
    side=String(side);if(!speechSide(side))return;
    if(Number(value)<=0){delete speechEffective[side];configureSpeech(side);}
}
function plaitsLpgEligible(side) {
    if(Math.round(uiValue('engine'))!==1)return false;
    var model=Math.round(uiValue(side+'_model')),mode=performanceMode();
    var triggered=mode===2 || (mode===1 && model===7 && uiValue(side+'_speech_words')!==0);
    return model<11 && !(model===7 && speechBank(side)>=0) && triggered;
}
function publishSpeechContext(side,force) {
    if(typeof messnamed!=='function' || typeof jsarguments==='undefined')return;
    var bank=speechBank(side),lpg=plaitsLpgEligible(side),signature=[bank,lpg,externalInput,performanceMode()].join('|'),key='speech-live:'+side;
    if(force || uiContextCache[key]!==signature){
        uiContextCache[key]=signature;
        messnamed(String(jsarguments[1])+'-global-motion-state','context',side+'_speech_word_bank',bank);
        messnamed(String(jsarguments[1])+'-global-motion-state','context',side+'_lpg_active',lpg?1:0);
        if(side==='a'){
            messnamed(String(jsarguments[1])+'-global-motion-state','context','external_input',externalInput?1:0);
            messnamed(String(jsarguments[1])+'-global-motion-state','context','effective_mode',performanceMode());
        }
    }
}

function warps_freeze() {
    var value=uiValue('algorithm');
    if (value>=7.999) setControl('algorithm',warpsBeforeFreeze<7.999 ? warpsBeforeFreeze : 6);
    else {warpsBeforeFreeze=value;setControl('algorithm',8);}
    sound_edit('algorithm');refreshControlContext();
}

function warps_audio() {
    if (typeof messnamed==='function' && typeof jsarguments!=='undefined')
        messnamed(String(jsarguments[1])+'-expanded-editor','audio',uiValue('warps_mod_source')===2 ? 'b' : 'a');
}

function auditionRuntime(on, side) {
    if (typeof messnamed !== 'function' || typeof jsarguments === 'undefined') return;
    var prefix = String(jsarguments[1]);
    messnamed(prefix+'-expanded-params', 'audition_side', side ? 1 : 0);
    messnamed(prefix+'-expanded-params', 'audition_on', on ? 1 : 0);
    messnamed(prefix+'-frame-audition-runtime', 'int', on ? 1 : 0);
}
function auditionInvalidate(reason, stop) {
    var previous = frameAudition;
    frameAudition = null;
    if (!previous) return;
    auditionRuntime(0, 0);
    if (previous && typeof messnamed === 'function' && typeof jsarguments !== 'undefined')
        messnamed(String(jsarguments[1])+'-frame-audition-command','cancelled',previous.token,String(reason||'cancelled'));
    if (previous && stop) transportWrite(0);
}
function audition_prepare(token) {
    if (!transportAlive || transportUpdating() || transitionPhase !== 'idle') return false;
    sequencerHalt('Source audition');
    var resume = frameAudition ? frameAudition.resume : uiValue('play') > 0;
    auditionInvalidate('replaced', false);
    frameAudition = {token:String(token), epoch:transportEpoch, resume:resume};
    transportWrite(0);
    return true;
}
function audition_start(token, side) {
    if (!frameAudition || frameAudition.token !== String(token) || frameAudition.epoch !== transportEpoch || transportUpdating()) return false;
    auditionRuntime(1, Number(side) > 0);
    transportWrite(1);
    return true;
}
function audition_finish(token) {
    if (!frameAudition || frameAudition.token !== String(token)) return false;
    var previous=frameAudition;
    frameAudition=null;
    auditionRuntime(0,0);
    if (previous.epoch === transportEpoch && !transportUpdating()) transportWrite(previous.resume ? 1 : 0);
    return true;
}
function audition_cancel() {
    auditionInvalidate('stopped',true);
    transportCancelResume();
}

function soundHistoryReflect() {
    var canUndo = soundUndoStack.length > 0 || !!soundGesture;
    uiBoxActive('sound_undo', canUndo);
    uiBoxActive('sound_redo', soundRedoStack.length > 0);
    uiLabel('sound_history_status', canUndo || soundRedoStack.length ?
        'Sound edits · Undo ' + (soundUndoStack.length + (soundGesture ? 1 : 0)) + ' · Redo ' + soundRedoStack.length : 'No sound changes to undo');
}

function soundHistoryCancelGesture() {
    soundHistoryGeneration++;
    cancelTask(soundHistoryTask); soundHistoryTask = null; soundGesture = null;
}

function soundHistoryPush(before, after, key) {
    if (JSON.stringify(before) === JSON.stringify(after)) return;
    soundUndoStack.push({before:clone(before), after:clone(after), key:key});
    if (soundUndoStack.length > SOUND_HISTORY_LIMIT) soundUndoStack.shift();
    soundRedoStack = [];
}

function soundHistoryFlush() {
    var gesture = soundGesture;
    soundHistoryCancelGesture();
    if (gesture) soundHistoryPush(gesture.before, gesture.after, gesture.key);
    soundHistoryReflect();
}

function soundHistoryApplied(values, change) {
    soundHistoryCancelGesture();
    soundObserved = clone(values);
    if (change && change.kind === 'edit') soundHistoryPush(change.before, values, change.key);
    else if (change && change.kind === 'replay') {
        var from = change.redo ? soundRedoStack : soundUndoStack;
        var to = change.redo ? soundUndoStack : soundRedoStack;
        if (from.length && from[from.length - 1] === change.entry) { from.pop(); to.push(change.entry); }
    }
    else if (!change) { soundUndoStack = []; soundRedoStack = []; }
    soundHistoryReflect();
}

// Called after a named numeric control has changed. Programmatic preset writes
// and performed MIDI pitches update the baseline without creating Undo entries.
function sound_edit(name) {
    name = String(name);
    if (!own(schema, name) || !transportAlive) return;
    var value;
    try { value = sanitize(name, uiValue(name)); }
    catch (ignored) { return; }
    if(name.indexOf('seq_')===0)sequencer_parameter_changed(name);
    if(!mutating && !soundHistoryMuted && (!soundObserved || soundObserved[name]!==value))speechInterrupt('Sound edited');
    if (!soundObserved) {
        if (!mutating && !soundHistoryMuted && transitionPhase !== 'waiting' && transitionPhase !== 'materials') soundObserved = capture();
        return;
    }
    if (mutating) return;
    if (soundHistoryMuted) {
        soundObserved[name] = value;
        if (soundGesture) {
            soundGesture.before[name] = value;
            if (soundGesture.after) soundGesture.after[name] = value;
        }
        if (pendingSoundHistory && pendingSoundHistory.kind === 'edit') pendingSoundHistory.before[name] = value;
        return;
    }
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') {
        soundObserved[name] = value; return;
    }
    if (soundObserved[name] === value) return;
    auditionInvalidate('sound edited',true);
    if (typeof messnamed === 'function' && typeof jsarguments !== 'undefined') messnamed(String(jsarguments[1])+'-workspace-command','changed');
    if (soundGesture && soundGesture.key !== name) soundHistoryFlush();
    if (!soundGesture) soundGesture = {key:name, before:clone(soundObserved), after:null};
    soundObserved[name] = value; soundGesture.after = clone(soundObserved);
    // A new edit makes the former redo branch obsolete immediately.
    soundRedoStack = [];
    cancelTask(soundHistoryTask);
    var generation = ++soundHistoryGeneration;
    soundHistoryTask = scheduleOnce(function () {
        if (generation !== soundHistoryGeneration || !transportAlive) return;
        soundHistoryTask = null; soundHistoryFlush();
    }, 250);
    soundHistoryReflect();
}

function soundHistoryPlanned(key) {
    soundHistoryFlush();
    return {kind:'edit', before:clone(soundObserved || capture()), key:key};
}

function replay_sound_history(redo) {
    transportCancelResume(); transportReflect();
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') {
        notify('Wait for the current sound change before using sound Undo or Redo.'); return;
    }
    soundHistoryFlush();
    var from = redo ? soundRedoStack : soundUndoStack;
    if (!from.length) return;
    var entry = from[from.length - 1];
    try {
        // Replay only fields this edit changed. MIDI pitches and material
        // bookkeeping excluded from sound history keep their latest values.
        var target = capture();
        for (var key in schema) if (own(schema, key) && entry.before[key] !== entry.after[key]) {
            target[key] = redo ? entry.after[key] : entry.before[key];
        }
        if (currentNote()) target.note = uiValue('note');
        queueValues(target, redo ? 'Sound change redone.' : 'Sound change undone.', null, null, {kind:'replay', redo:redo, entry:entry});
        soundHistoryReflect();
    } catch (err) { notify('Sound history could not be applied: ' + err.message); }
}
function undo_sound() { replay_sound_history(false); }
function redo_sound() { replay_sound_history(true); }

function transportUpdating() {
    if (transportOperation) return true;
    var g = materialsManager(false);
    return !!(g && g.busy);
}

function transportReflect() {
    if (!transportAlive) return;
    var playing = uiValue('play') > 0 ? 1 : 0;
    var updating = transportUpdating() ? 1 : 0;
    var canResume = transportOperation && transportOperation.resume && transportOperation.epoch === transportEpoch ? 1 : 0;
    var speechPending=!!speechAuditionTask;
    uiLabel('transport_status', speechPending ? 'Speech · preparing audition' : autoPlayPending ? 'Auto Play · waiting for sound' : updating ? (canResume ? 'Updating · playback resumes when ready' : 'Updating · playback stays stopped') : playing ? 'Playing' : 'Stopped');
    uiMessage('play', 'text', [updating || autoPlayPending || speechPending ? 'STOP' : 'PLAY'], false);
    uiMessage('play', 'texton', ['STOP'], false);
    uiHint('play', autoPlayPending ? 'Stop cancels this selection audition.' : updating ? 'Stop cancels playback after this material update.' : playing ? 'Stop playback.' : 'Start playback.');
    for(var i=0;i<2;i++){
        var button=(i?'b':'a')+'_speech_play',text=updating||autoPlayPending||speechPending||playing ? 'STOP MIX' : 'PLAY MIX';
        uiMessage(button,'text',[text],false);uiMessage(button,'texton',[text],false);
    }
    if (typeof messnamed === 'function' && typeof jsarguments !== 'undefined') {
        messnamed(String(jsarguments[1]) + '-expanded-editor-command', 'transport_state', playing, updating, canResume);
    }
}

function transportWrite(value) {
    transportInternal++;
    try { control('play').message('int', value > 0 ? 1 : 0); }
    finally { transportInternal--; }
    transportOutput();
    transportReflect();
}

// Only this accepted-state bus reaches the audio mute and DSP-start graph.
// Raw live.text output is a request and must never start DSP on a rejected click.
function transportOutput() {
    if (transportAlive && typeof messnamed === 'function' && typeof jsarguments !== 'undefined') {
        messnamed(String(jsarguments[1]) + '-transport-output', 'int', uiValue('play') > 0 ? 1 : 0);
    }
}

function transportCancelResume() {
    if(!sequencerTransportStarting)sequencerHalt('Transport or sound changed');
    speechInterrupt('Playback or sound changed');
    cancelAutoPlaySelection();
    auditionInvalidate('transport or sound changed', true);
    transportEpoch++;
    if (transportOperation) transportOperation.resume = false;
}

function transportRequest(value) {
    if (!transportAlive) return;
    var wanted = Number(value) > 0 ? 1 : 0;
    // Explicit Stop must mute before Halt restores a saved Pulse mode. Manual
    // MIDI/HOLD/HIT takeover calls Halt directly and keeps accepted playback.
    if(!wanted&&sequencerState.running)transportWrite(0);
    transportCancelResume();
    if (wanted && transportUpdating()) {
        transportWrite(0);
        notify('Materials are updating. Playback stays stopped; press PLAY when ready.');
        return;
    }
    transportWrite(wanted);
}

// Main live.text emits even when its current value is already zero. During an
// update its label says STOP: that click cancels pending listening, not toggles on.
function play_changed(value) {
    if (transportInternal || !transportAlive) return;
    if (!isFinite(Number(value))) return;
    if(Number(value)<=0&&sequencerState.running)transportOutput();
    if (autoPlayPending || speechAuditionTask || transportUpdating()) transportRequest(0);
    else { transportCancelResume(); transportOutput(); transportReflect(); }
}

function transport_stop() { transportRequest(0); }
function engineContextReflect(force) {
    if (!transportAlive) return;
    var engine = Math.round(uiValue('engine'));
    var label = engine === 2 ? 'Expanded · editable wave, partial and audio banks.' :
        engine === 1 ? 'Plaits · built-in tables; custom waves are in Expanded.' :
        'Coupled · built-in waves; custom waves are in Expanded.';
    uiLabel('engine_context', label);
    if ((force || transportEngineReflected !== engine) && typeof messnamed === 'function' && typeof jsarguments !== 'undefined') {
        messnamed(String(jsarguments[1]) + '-expanded-editor-command', 'engine_context', engine);
        transportEngineReflected = engine;
    }
}
function transport_query() { transportReflect(); engineContextReflect(true); }
function material_mute() { if (transportAlive) transportWrite(0); }

function material_begin(token, policy) {
    token = Number(token); policy = String(policy);
    if (!transportAlive || !isFinite(token) || token !== Math.floor(token) || token <= transportLastToken) return;
    sequencerHalt('Materials changed');
    transportLastToken = token;
    speechInterrupt('Materials changed');
    cancelAutoPlaySelection();
    auditionInvalidate('materials changed', true);
    var resume = policy === 'listen' || (policy === 'keep' && uiValue('play') > 0);
    var manager=materialsManager(false);
    var initializing=!!(manager && typeof manager.is_initialized === 'function' && !manager.is_initialized());
    transportOperation = {token:token, epoch:transportEpoch, resume:resume, initializing:initializing};
    transportWrite(0);
}

function material_success(token) {
    if (!transportAlive || !transportOperation || Number(token) !== transportOperation.token) return;
    var resume = transportOperation.resume && transportOperation.epoch === transportEpoch;
    var initializing=transportOperation.initializing;
    transportOperation = null;
    if (!initializing && typeof messnamed === 'function' && typeof jsarguments !== 'undefined') messnamed(String(jsarguments[1])+'-workspace-command','changed');
    // The manager emits success only after x_ready=1 and busy=false. Still
    // refuse to start if another operation is already busy in this instance.
    if (resume && !transportUpdating()) transportWrite(1);
    else transportReflect();
}

function material_failure(token) {
    if (!transportAlive || !transportOperation || Number(token) !== transportOperation.token) return;
    speechInterrupt('Material update failed');
    cancelAutoPlaySelection();
    transportOperation = null;
    transportWrite(0);
}

function materialsManager(required) {
    if (typeof Global === 'undefined' || typeof jsarguments === 'undefined') {
        if (required) throw new Error('Material manager is not available');
        return null;
    }
    var g = new Global('dualosc_assets_' + jsarguments[1]);
    if (typeof g.snapshot !== 'function' || typeof g.validate_state !== 'function') {
        if (required) throw new Error('Wait for the material banks to initialize');
        return null;
    }
    return g;
}

function captureMaterials() {
    var g = materialsManager(false);
    if (!g) return null;
    if (g.busy) throw new Error('Wait for the material edit to finish');
    var text = g.snapshot();
    activeMaterialsSignature = text;
    return JSON.parse(text);
}

function validateMaterials(value) {
    if (value === null || value === undefined) return null;
    var text = JSON.stringify(value);
    var g = materialsManager(true);
    var error = g.validate_state(text);
    if (error) throw new Error(String(error));
    return value;
}

function restoreMaterials(value) {
    if (value === null || value === undefined) return;
    var text = JSON.stringify(value);
    if (text === activeMaterialsSignature) return;
    var g = materialsManager(true);
    if (g.busy) throw new Error('Wait for the current material edit to finish');
    var problem = g.validate_state(text);
    if (problem) throw new Error(String(problem));
    // Host restores have policy none; they never inherit an editor's listen request.
    material_mute();
    g.restore_state(text);
    materialRestoreSignature = text;
    materialWaitStarted = new Date().getTime();
}

function expanded_edit(key, value) {
    key = String(key);
    if (key.indexOf('x_') !== 0 || !own(schema, key)) return;
    try {
        var next = sanitize(key, Number(value));
        var audition = next !== uiValue(key) && expandedVoiceSelection(key);
        if (pendingValues && (transitionPhase === 'waiting' || transitionPhase === 'materials')) {
            // Keep the original transition deadline and asset restore, but
            // merge the latest edit instead of capturing a half-applied state.
            pendingValues[key] = next;
            if (!schema[key][2]) setControl(key, next);
            if (audition) queueAutoPlaySelection();
            return;
        }
        if (schema[key][2] && next !== uiValue(key)) {
            var state = capture(); state[key] = next;
            queueValues(state, 'Expanded oscillator updated.', null, null, soundHistoryPlanned(key));
        } else setControl(key, next);
        if (audition) queueAutoPlaySelection();
    } catch (err) { notify('Control update failed: ' + err.message); }
}

// The shared panel edits parent-owned values. DSP modulation never writes
// these base controls, so snapshots and Undo contain intentional edits only.
function global_edit(key, value) {
    key = String(key);
    if (key === 'query') { global_query(); return; }
    if (key.indexOf('gm_') !== 0 || !own(schema, key)) return;
    try {
        var next = sanitize(key, Number(value));
        if (pendingValues && (transitionPhase === 'waiting' || transitionPhase === 'materials')) {
            pendingValues[key] = next;
            if (!schema[key][2]) setControl(key, next);
            return;
        }
        if (schema[key][2] && next !== uiValue(key)) {
            var state = capture(); state[key] = next;
            queueValues(state, 'Global motion updated.', null, null, soundHistoryPlanned(key));
        } else setControl(key, next);
    } catch (err) { notify('Global motion update failed: ' + err.message); }
}

function global_query() {
    if (!transportAlive || typeof messnamed !== 'function' || typeof jsarguments === 'undefined') return;
    var bus = String(jsarguments[1]) + '-global-motion-state';
    for (var key in schema) if (own(schema, key)) {
        messnamed(bus, key.indexOf('gm_') === 0 ? 'reflect' : 'context', key, uiValue(key));
    }
    publishSpeechContext('a',true);publishSpeechContext('b',true);
    transport_query();
}

function material_param(key, value) {
    key = String(key);
    if (key.indexOf('x_') === 0 && own(schema, key)) {
        soundHistoryMuted++;
        try { setControl(key, sanitize(key, Number(value))); }
        catch (err) { notify('Material control failed: ' + err.message); }
        finally { soundHistoryMuted--; }
    }
}

function enginePage(engine) { return engine === 2 ? 3 : engine === 1 ? 2 : 0; }

function materials_changed(value) {
    transportReflect();
    if (Number(value) !== 1) return;
    // Imports, recording and restore can resize/replace shared source buffers.
    // Restart the parent readers just as the editor restarts its own readers.
    for (var side=0;side<2;side++) {
        var player=control('warps_audio_'+(side ? 'b' : 'a'),false);
        if (player) player.message('startloop');
    }
    if (transitionPhase === 'materials') return;
    try {
        var g = materialsManager(false);
        if (g && !g.busy) activeMaterialsSignature = g.snapshot();
    } catch (err) { notify('Material status: ' + err.message); }
}

function expanded_command(command) {
    if (command === 'play') transportRequest(1);
    else if (command === 'stop') transportRequest(0);
    else if (command === 'toggle_play') transportRequest(autoPlayPending || speechAuditionTask || transportUpdating() ? 0 : uiValue('play') > 0 ? 0 : 1);
    else if (command === 'transport_query') transport_query();
    else if (command === 'hit') hit();
    else if (command === 'panic') panic();
    else if (command === 'activate_expanded') {page(3);notify('Expanded is now audible. Your unfinished edits are retained.');}
}

function own(object, key) {
    return Object.prototype.hasOwnProperty.call(object, key);
}

function notify(text) {
    outlet(1, String(text));
}

function control(name, required) {
    var object=controlObjectCache[name],valid=false;
    if (object) {
        try {var validity=object.valid;valid=validity===true || validity===1;
            var actualName=object.varname;
            if (valid && typeof actualName==='string' && actualName!==name) valid=false;
        } catch (ignored) {}
        if (valid) return object;
        delete controlObjectCache[name];
        // A replacement object needs the metadata again even when the value
        // is unchanged. Never cache missing/dynamically invalid references.
        for (var cached in uiContextCache) if (own(uiContextCache,cached) && cached.indexOf(name+':')===0) delete uiContextCache[cached];
    }
    object = host.patcher.getnamed(name);
    if (object) {
        try {var validity=object.valid;if (validity===true || validity===1) controlObjectCache[name]=object;}
        catch (ignored2) {}
    }
    if (!object && required !== false) throw new Error('Missing control: ' + name);
    return object;
}

function optionalSet(name, value) {
    var object = control(name, false);
    if (object) object.message('set', value);
}

// UI metadata is deliberately separate from numeric parameter messages. The
// sound values remain valid in presets, scenes and inactive controls.
function uiValue(name) {
    var object = control(name, false);
    if (!object) return own(base, name) ? base[name] : 0;
    var value = object.getvalueof();
    if (value instanceof Array) value = value[0];
    value = Number(value);
    return isFinite(value) ? value : own(base, name) ? base[name] : 0;
}

function uiMessage(name, property, values, boxAttribute) {
    var object = control(name, false);
    if (!object) return;
    var cacheKey = name + ':' + (boxAttribute ? 'box:' : '') + property;
    var signature = JSON.stringify(values);
    if (uiContextCache[cacheKey] === signature) return;
    // Common box attributes use sendbox; object-specific attributes do not.
    if (boxAttribute) {
        if (values.length === 4) object.message('sendbox', property, values[0], values[1], values[2], values[3]);
        else object.message('sendbox', property, values[0]);
    } else {
        if (values.length === 4) object.message(property, values[0], values[1], values[2], values[3]);
        else object.message(property, values[0]);
    }
    uiContextCache[cacheKey] = signature;
}

function uiLabel(name, text) {
    uiMessage(name, 'set', [String(text)], false);
}

function uiHint(name, text) {
    uiMessage(name, 'hint', [String(text)], true);
    uiMessage(name, 'annotation', [String(text)], true);
}

function uiDialActive(name, active) {
    uiMessage(name, 'active', [active ? 1 : 0], false);
    uiMessage(name, 'textcolor', active ? [0.93, 0.95, 0.95, 1] : [0.45, 0.50, 0.53, 1], false);
}

function uiBoxActive(name, active) {
    uiMessage(name, 'ignoreclick', [active ? 0 : 1], true);
    uiMessage(name, 'textcolor', active ? [0.93, 0.95, 0.95, 1] : [0.45, 0.50, 0.53, 1], true);
}

function refreshControlContext() {
    if (mutating) return;
    engineContextReflect(false);
    uiBoxActive('note', !externalInput);
    uiBoxActive('gate', !externalInput);
    uiBoxActive('hit_button', !externalInput);
    uiLabel('performance_source', externalInput ?
        'Input: FLUX / ES-8\nPitch, VEL and gestures.\nNOTE / HOLD / HIT inactive.' :
        typeof sequencerState!=='undefined'&&sequencerState.running ?
        (performanceMode()===0 ? 'Input: Sequencer · Drone\nHeld tone; rests advance motion.' : 'Input: Sequencer · Gated\nMIDI / HOLD / HIT take over.') :
        'Input: Manual / MIDI\nLast held note takes priority');
    var engine = Math.round(uiValue('engine'));
    var mode = performanceMode();
    var coreSelected = engine === 0;
    var motionButton = control('tab_motion', false);
    if (motionButton) motionButton.hidden = !coreSelected;
    uiBoxActive('tab_motion', coreSelected);
    uiHint('tab_motion', 'Core timbre envelope and Core LFOs. Shared amplitude controls stay visible below every engine.');
    var modelIndices = [];
    var sides = ['a', 'b'];
    var parameters = ['harmonics', 'timbre', 'morph'];
    for (var i = 0; i < sides.length; i++) {
        var side = sides[i];
        var modelIndex = Math.max(0, Math.min(15, Math.round(uiValue(side + '_model'))));
        modelIndices.push(modelIndex);
        var model = plaitsModels[modelIndex];
        var fullAux=uiValue(side+'_aux')>=0.999999 && !motionMayMove(side+'_aux');
        var dependency='';
        if (fullAux && modelIndex===6) dependency='Root only: chord type affects OUT.';
        if (fullAux && (modelIndex===10 || modelIndex===11)) dependency='AUX is the raw exciter: Harmonics and Morph affect OUT.';
        if (fullAux && modelIndex===12) dependency=mode===0 ? 'AUX is the exciter: Material and Decay affect OUT.' : 'AUX is the exciter: Material affects OUT; Morph changes the strike.';
        if (modelIndex===2 && uiValue(side+'_timbre')<=0) dependency='Raise FM depth to hear ratio and feedback; modulation may also raise it.';
        if (fullAux && modelIndex===1 && uiValue(side+'_timbre')<=0) dependency='AUX is a sine at zero Fold; raise Fold to hear shaping.';
        var naiveAux=fullAux && modelIndex===7 && uiValue(side+'_harmonics')===0 && !externalInput &&
            !motionMayMove(side+'_harmonics') && !(uiValue(side+'_depth')!==0 && Math.round(uiValue(side+'_target'))===0);
        if(naiveAux)dependency='Naive AUX is the excitation buzz. Phoneme and vocal character shape OUT only.';
        for (var j = 0; j < parameters.length; j++) {
            var key = parameters[j];
            var label = model.labels[key];
            var help = model.help[key];
            if (modelIndex >= 13 && key === 'morph' && mode === 0) {
                label = 'Sustained level';
                help = 'Without triggers, MORPH sets the sustained drum level. Keys and Pulse modes use it for triggered decay.';
            }
            var inactive=(naiveAux && key!=='harmonics') || fullAux && ((key==='harmonics' && (modelIndex===6 || modelIndex===10 || modelIndex===11 || modelIndex===12)) || (key==='morph' && (modelIndex===10 || modelIndex===11 || (modelIndex===12 && mode===0))));
            uiDialActive(side+'_'+key,!inactive);
            if (inactive) help+=' Inactive at full AUX; the saved value is retained for OUT.';
            else if (dependency) help+=' '+dependency;
            uiLabel(side + '_' + key + '_label', label);
            uiHint(side + '_' + key, model.name + ': ' + help);
            uiHint(side + '_' + key + '_label', model.name + ': ' + help);
        }
        var shortDependency='';
        if (dependency) shortDependency=modelIndex===6 ? 'Chord type affects OUT only.' : modelIndex===10 || modelIndex===11 ? 'OUT H/M inactive at AUX=1.' : modelIndex===12 ? (mode===0 ? 'Material / Decay: OUT only.' : 'Material: OUT only.') : modelIndex===2 ? 'Ratio/feedback need FM depth.' : 'Raise Fold to hear shaping.';
        uiLabel(side + '_aux_note', model.aux_label+(shortDependency ? '\n'+shortDependency : ''));
        uiHint(side + '_aux', 'OUT / AUX blend: 0 = main, 1 = auxiliary. ' + model.aux_help);
        uiHint(side + '_aux_note', model.aux_help+(dependency ? ' '+dependency : ''));
        uiHint(side+'_speech_words','Word controls enables Keys/HIT utterances, speed and prosody. Morph modulation is sampled and smoothed by the external; Legacy keeps direct CV. Drone uses direct CV in either setting.');
        var speech=configureSpeech(side), speechSelected=modelIndex===7;
        uiBoxActive(side+'_speech_words',speechSelected);
        uiBoxActive(side+'_speech_speed',speechSelected && speech.word);
        uiBoxActive(side+'_speech_prosody',speechSelected && speech.word);
        uiHint(side+'_speech_prosody','LPC word pitch contour: 0 = flat, +1 = recorded contour, -1 = inverted contour. Note still sets the played pitch.');
        uiHint(side+'_speech_speed','Signed LPC word speed: 0 = normal, positive = faster, negative = slower. Vocal character can also alter duration.');
        uiLabel(side+'_speech_note',!speechSelected ? 'Select Speech for vocal controls' : mode===0 ? 'Drone: scan phonemes / word segments; speed and prosody need triggers.' : !speech.advanced ? 'Legacy routing retained. Choose Word controls for Keys/HIT utterances.' : speech.word ? 'Word bank '+(speech.bank+1)+' · Keys/HIT/Pulse utterances · Morph selects the word.' : 'Vowel / phoneme family · move Voice toward word banks for speed/prosody.');
        refreshSpeechBrowser(side);
        var pulse = Math.round(uiValue('c_wave_' + side)) === 3;
        uiDialActive('c_pw_' + side, pulse);
        uiLabel('core_' + side + '_pw_note', pulse ? 'Pulse width active.' : 'Pulse width: pulse waveform only.');
        uiHint('c_pw_' + side, pulse ? 'Pulse duty fraction, 0.05 to 0.95.' : 'Inactive for this waveform. The saved width is retained for the Pulse waveform.');
    }

    var envelopeControls = ['c_mattack', 'c_mdecay', 'c_msustain',
                            'c_env_fm', 'c_env_fold'];
    for (var e = 0; e < envelopeControls.length; e++) uiDialActive(envelopeControls[e], coreSelected);
    uiDialActive('c_mrelease',coreSelected && mode!==0);
    uiHint('c_mrelease',mode===0 ? 'Drone holds the timbre envelope gate. Release is retained for Keys/Pulse gate falls.' : 'Timbre release after a gate fall.');
    for (var lfo = 1; lfo <= 2; lfo++) {
        var stem = 'c_lfo' + lfo;
        var target = Math.round(uiValue(stem + '_target'));
        uiDialActive(stem + '_rate', coreSelected);
        var pulseTarget=target===3, anyPulse=Math.round(uiValue('c_wave_a'))===3 || Math.round(uiValue('c_wave_b'))===3;
        uiDialActive(stem + '_depth', coreSelected && target !== 0 && (!pulseTarget || anyPulse));
        uiBoxActive(stem + '_target', coreSelected);
        uiHint(stem + '_depth', target === 0 ? 'Select a destination to use this amount; its saved value is retained.' : pulseTarget && !anyPulse ? 'No Pulse waveform is selected. This amount is retained until A or B uses Pulse.' : pulseTarget ? 'Pulse-width modulation affects only cores using the Pulse waveform.' : 'Signed modulation amount. Fold affects both cores.');
    }
    uiLabel('core_motion_note', coreSelected ?
        'Core modulation: fold / pulse width affect A + B.' :
        'Core timbre inactive; amplitude ADSR shapes the selected engine.');
    uiLabel('core_scope_note', 'FM/PM index includes self-PM for A + B.\nAt index 1, positive envelope depth is capped.');
    uiHint('c_env_fm', 'Adds the timbre envelope to shared FM/PM index, then clamps to 0–1. Lower the base index to leave room for a positive amount.');
    uiHint('c_env_fold', 'Adds the timbre envelope to BOTH core fold amounts, then clamps each to 0–4.');

    var eligibleA = modelIndices[0]<11 && !(modelIndices[0]===7 && speechBank('a')>=0);
    var eligibleB = modelIndices[1]<11 && !(modelIndices[1]===7 && speechBank('b')>=0);
    var triggerA=mode===2 || (mode===1 && modelIndices[0]===7 && uiValue('a_speech_words')!==0);
    var triggerB=mode===2 || (mode===1 && modelIndices[1]===7 && uiValue('b_speech_words')!==0);
    var usesA=eligibleA && triggerA,usesB=eligibleB && triggerB;
    for(var si=0;si<2;si++){
        var ss=si?'b':'a',colourActive=currentPage===2 && plaitsLpgEligible(ss);
        var colourControl=control(ss+'_lpg_colour',false),colourLabel=control(ss+'_lpg_colour_label',false);
        if(colourControl)colourControl.hidden=!colourActive;
        if(colourLabel)colourLabel.hidden=!colourActive;
        uiBoxActive(ss+'_lpg_colour',colourActive);
        publishSpeechContext(ss,false);
    }
    var decayActive = engine === 1 && (usesA || usesB);
    uiDialActive('decay', decayActive);
    var decayNote, decayHelp;
    if (engine !== 1) {
        decayNote = 'Plaits only\nInternal envelope / LPG';
        decayHelp = 'Select Plaits / Warps for this control. Internal envelope / LPG decay is shared.';
    } else if (!eligibleA && !eligibleB) {
        decayNote = 'Voice / word envelopes\nInternal LPG bypassed.';
        decayHelp = 'Physical/drum models and triggered Speech words use their own envelope. Their internal LPG is bypassed.';
    } else if (!usesA && !usesB) {
        decayNote = 'Pulse mode only\nInternal envelope / LPG';
        decayHelp = 'The internal LPG is not triggered for these continuous models in this mode. Use Pulse mode for this control.';
    } else if (usesA && usesB) {
        decayNote = (mode===2 ? 'Pulse' : 'Keys / words')+': A + B\nInternal envelope / LPG';
        decayHelp = 'Applies to the internal envelope / LPG of both Plaits A and B in '+(mode===2 ? 'Pulse mode.' : 'Keys with Speech Word controls.');
    } else {
        decayNote = 'LPG: ' + (usesA ? 'A' : 'B') + ' only\nOther side bypassed / sustained.';
        decayHelp = 'Applies to the internal LPG of Plaits ' + (usesA ? 'A' : 'B') + '. The other side has its own envelope or is sustained.';
    }
    uiLabel('plaits_decay_note', decayNote);
    uiHint('decay', decayHelp + ' This is separate from the shared amplitude ADSR.');
    uiHint('plaits_decay_note', decayHelp);
    var algorithm=uiValue('algorithm'), vocoder=algorithm>5.4, carrier=Math.round(uiValue('warps_carrier'));
    var modNames=['B','Audio A loop','Audio B loop','Live input 1','Live input 2'];
    var carrierNames=vocoder ? ['A','saw','pulse','noise'] : ['A','sine','triangle','saw'];
    uiLabel('warps_context_note',(vocoder ? 'Vocoder' : 'Cross-modulation')+' · '+carrierNames[carrier]+' / '+modNames[Math.round(uiValue('warps_mod_source'))]);
    var algorithmMoves=motionMayMove('algorithm');
    uiLabel('warps_algorithm_note',algorithm>=7.999 ? (algorithmMoves ? 'Freeze endpoint\nModulation may thaw' : 'Frozen analysis\nPress THAW to release') : vocoder ? 'Algorithm: release\nShape: formants' : 'Algorithm: blend\nShape: character');
    uiMessage('warps_freeze','text',[algorithm>=7.999 ? 'THAW' : 'FREEZE'],false);
    uiBoxActive('warps_freeze',vocoder || algorithmMoves);
    uiHint('shape_timbre',vocoder ? 'Vocoder formant shift, 0–1; center preserves the band alignment.' : 'Tone/shape within the current cross-modulation algorithm.');
    uiHint('algorithm',vocoder ? 'Vocoder release increases toward 8; 8 freezes the analysis. Freeze/Thaw stores and restores this setting.' : 'Continuous scan across crossfade, folder, ring, XOR, comparator and vocoder.');
    uiHint('drive_a','Carrier input level / drive. A is the external carrier; internal carrier selection changes its role.');
    uiHint('drive_b','Selected modulator level / drive. A rich modulator is needed to hear vocoding.');
    uiHint('warps_mod_source','Select B, an existing loaded/recorded source loop, or a physical audio input. LOAD AUDIO opens source import/recording; Plaits remains the audible engine.');
    uiHint('warps_carrier',vocoder ? 'Internal vocoder carrier: saw, pulse or unpitched noise. Carrier A uses Plaits A.' : 'Internal cross-modulation carrier: sine, triangle or saw. The same slots become saw/pulse/noise in the vocoder.');
    uiBoxActive('warps_carrier_hz',carrier!==0);
    uiHint('warps_carrier_hz',carrier===0 ? 'Inactive with external Carrier A; saved frequency is retained.' : vocoder && carrier===3 ? 'Noise tone: sets the carrier low-pass cutoff to approximately four times this Hz value, with gain compensation.' : 'Internal carrier frequency in Hz. In vocoder Noise this controls filter tone rather than a periodic pitch.');
    uiBoxActive('warps_pre_gain',vocoder || algorithmMoves);
    uiHint('balance',uiValue('wet')>=1 && !motionMayMove('wet') ? 'Dry balance is inaudible at Processed=1; retained for the dry mix.' : 'Balances A/B in the dry mix only.');
    uiHint('width',uiValue('wet')>=1 && !motionMayMove('wet') ? 'Dry width is inaudible at Processed=1; retained for the dry mix.' : 'Stereo width of the dry mix only; Warps processing is mono.');
    uiDialActive('c_release',mode!==0);
    uiHint('c_release',mode===0 ? 'Drone holds the amplitude envelope gate. Release is retained for Keys/Pulse gate falls.' : 'Amplitude release after a gate fall.');

    uiBoxActive('pulse_rate', mode === 2);
    uiLabel('pulse_rate_note', mode === 2 ? 'Pulse clock active' : mode === 1 ? 'MIDI / HOLD / HIT' : 'Sustained tone');
    uiHint('mode', 'Drone sustains continuously. Pulse repeats automatically at Pulse Hz. Keys / MIDI follows played notes or HOLD; HIT auditions one note.');
    uiHint('pulse_rate', mode === 2 ? 'Shared Pulse clock, 0.1–8 Hz, with a 25% high gate.' : 'Inactive outside Pulse mode; the saved clock rate is retained.');
    if(typeof speech_phrase_reflect==='function')speech_phrase_reflect();
}

function ui_changed(name) {
    if (name === 'a_model' || name === 'b_model' || name === 'c_wave_a' || name === 'c_wave_b') {
        var value = uiValue(name), previous = autoPlaySelections[name];
        autoPlaySelections[name] = value;
        var engine = name.indexOf('c_wave_') === 0 ? 0 : 1;
        if (!mutating && !soundHistoryMuted && previous !== undefined && previous !== value &&
            Math.round(uiValue('engine')) === engine) queueAutoPlaySelection();
    }
    if (name==='a_harmonics' || name==='b_harmonics') delete plaitsEffectiveH[String(name).charAt(0)];
    refreshControlContext();
    if(!mutating && typeof speech_phrase_reflect==='function')speech_phrase_reflect();
}

function sanitize(name, value) {
    if (!own(schema, name)) throw new Error('Unknown parameter: ' + name);
    if (typeof value !== 'number' || !isFinite(value)) {
        throw new Error('Invalid numeric value for ' + name);
    }
    var bounds = schema[name];
    var number = Math.max(bounds[0], Math.min(bounds[1], value));
    return bounds[2] ? Math.round(number) : number;
}

function setControl(name, value) {
    var number = sanitize(name, value);
    if(name.indexOf('seq_')===0)sequencerInvalidateSettings();
    mergePendingParameter(name, number);
    control(name).message(schema[name][2] ? 'int' : 'float', number);
}

function mergePendingParameter(name, value) {
    if (pendingValues && (transitionPhase === 'waiting' || transitionPhase === 'materials')) {
        pendingValues[name] = value;
    }
}

// Main controls already emit to their DSP destinations. This callback only
// retains newer user edits so an older queued sound cannot overwrite them.
function live_edit(name, value) {
    if (mutating) return;
    name = String(name);
    if (!own(schema, name)) return;
    try { mergePendingParameter(name, sanitize(name, Number(value))); }
    catch (err) { notify('Control update failed: ' + err.message); }
}

function clone(values) {
    var result = {};
    for (var key in values) if (own(values, key)) result[key] = values[key];
    return result;
}

function validate(values) {
    if (!values || typeof values !== 'object' || values instanceof Array) {
        throw new Error('A complete parameter object is required');
    }
    var result = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        if (!own(values, key)) throw new Error('Missing parameter: ' + key);
        result[key] = sanitize(key, values[key]);
    }
    return result;
}

function capture() {
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') throw new Error('Sound change is still being applied');
    var values = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        var value = control(key).getvalueof();
        if (value instanceof Array) value = value[0];
        values[key] = sanitize(key, Number(value));
    }
    return values;
}

function preflight() {
    for (var key in schema) if (own(schema, key)) control(key);
}

function cancelTask(task) {
    if (task && task.valid !== false) {
        task.cancel();
        if (typeof task.freepeer === 'function') task.freepeer();
    }
}

function scheduleOnce(callback, delay) {
    // Max Tasks persist outside JavaScript scope until their native peer is freed.
    var task = new Task(function () {
        try { callback(); }
        finally {
            if (task.valid !== false && typeof task.freepeer === 'function') task.freepeer();
        }
    }, host);
    task.schedule(delay);
    return task;
}

function writeValues(values, historyChange) {
    preflight();
    mutating++;
    try {
        // Model choice precedes model-dependent values. Mode/engine are applied last.
        setControl('a_model', values.a_model);
        setControl('b_model', values.b_model);
        for (var key in schema) {
            if (own(schema, key) && key !== 'a_model' && key !== 'b_model' && key !== 'mode' && key !== 'engine') {
                setControl(key, values[key]);
            }
        }
        setControl('mode', values.mode);
        setControl('engine', values.engine);
    } finally {
        mutating--;
    }
    algorithm_changed(values.algorithm);
    updatePage(currentPage === 1 && values.engine === 0 ? 1 : enginePage(values.engine));
    refreshControlContext();
    soundHistoryApplied(values, historyChange);
    sequencer_reflect();
}

function finishTransition(generation, message) {
    if (generation !== transitionGeneration) return;
    releaseTask = null;
    transitionPhase = 'idle';
    autoPlayReady = true;
    outlet(0, 1.0);
    if (message) notify(message);
}

function commitPending(generation) {
    if (generation !== transitionGeneration || !pendingValues) return;
    applyTask = null;
    try {
        var g = materialsManager(false);
        if (materialRestoreSignature !== null) {
            if (!g) throw new Error('Material manager was closed during loading');
            if (g.busy) {
                if (new Date().getTime() - materialWaitStarted > 30000) throw new Error('Material load timed out');
                transitionPhase = 'materials';
                applyTask = scheduleOnce(function(){commitPending(generation);},25);
                return;
            }
            if (g.restore_status !== 'success') {
                // A later factory or different asset request can supersede a
                // failed restore. Only fail the target that still needs it.
                var failedSignature = materialRestoreSignature;
                materialRestoreSignature = null;
                if (pendingMaterials && JSON.stringify(pendingMaterials) === failedSignature) {
                    throw new Error(g.restore_error || 'Source audio could not be restored');
                }
            } else activeMaterialsSignature = materialRestoreSignature;
            materialRestoreSignature = null;
        }
        if (pendingMaterials && JSON.stringify(pendingMaterials) !== activeMaterialsSignature) {
            if (g && g.busy) {
                if (!materialWaitStarted) materialWaitStarted = new Date().getTime();
                if (new Date().getTime() - materialWaitStarted > 30000) throw new Error('Material operation did not finish');
            } else restoreMaterials(pendingMaterials);
            transitionPhase = 'materials';
            applyTask = scheduleOnce(function(){commitPending(generation);},25);
            return;
        }
        var values = pendingValues;
        var message = pendingMessage;
        var scenes = pendingScenes;
        var historyChange = pendingSoundHistory;
        pendingSoundHistory = null;
        pendingValues = null; pendingMessage = ''; pendingScenes = null; pendingMaterials = null;
        materialWaitStarted = 0;
        writeValues(values, historyChange);
        if (scenes) {
            sceneA = scenes.a;
            sceneB = scenes.b;
            sceneMaterialsA = scenes.ma || null;
            sceneMaterialsB = scenes.mb || null;
            optionalSet('scene_morph', 0);
        }
        transitionPhase = 'settling';
        cancelTask(releaseTask);
        releaseTask = scheduleOnce(function () { finishTransition(generation, message); }, 25);
    } catch (err) {
        speechInterrupt('Sound could not be applied');
        cancelAutoPlaySelection();
        pendingValues = null; pendingMessage = ''; pendingScenes = null; pendingMaterials = null;
        pendingSoundHistory = null;
        materialRestoreSignature = null; materialWaitStarted = 0;
        transitionPhase = 'idle';
        outlet(0, 1.0);
        transportReflect();
        notify('Sound could not be applied: ' + err.message);
    }
}

function queueValues(values, message, scenes, materials, historyChange) {
    sequencerHalt('Sound replaced');
    speechInterrupt('Sound replaced');
    cancelAutoPlaySelection();
    transportReflect();
    auditionInvalidate('sound changed', true);
    var clean = validate(values);
    preflight();
    validateMaterials(materials);
    soundHistoryCancelGesture();
    pendingSoundHistory = historyChange || null;
    pendingValues = clean;
    pendingMessage = message || '';
    pendingScenes = scenes || null;
    pendingMaterials = materials || null;
    if (transitionPhase === 'waiting' || transitionPhase === 'materials') return;
    transitionGeneration++;
    var generation = transitionGeneration;
    if (transitionPhase === 'settling') {
        cancelTask(releaseTask);
        releaseTask = null;
        commitPending(generation);
        return;
    }
    transitionPhase = 'waiting';
    outlet(0, 0.0);
    applyTask = scheduleOnce(function () { commitPending(generation); }, 25);
}

function factoryValues(index) {
    var values = clone(base);
    var selected = factories[index];
    for (var key in selected.values) if (own(selected.values, key)) values[key] = selected.values[key];
    return validate(values);
}

function factory(index) {
    var value = Number(index);
    if (!isFinite(value)) return false;
    var selected = Math.max(0, Math.min(factories.length - 1, Math.floor(value)));
    transportCancelResume(); transportReflect();
    try {
        var values = factoryValues(selected);
        optionalSet('factory', selected);
        var suffix = values.mode === 0 ? ' — Drone.' : values.mode === 1 ? ' — play MIDI, use HOLD, or press HIT.' : ' — Pulse mode.';
        queueValues(values, factories[selected].name + suffix);
        return true;
    } catch (err) {
        notify('Factory sound failed: ' + err.message);
        return false;
    }
}

function factory_select(index) {
    if (factory(index)) queueAutoPlaySelection();
}

function updatePage(index) {
    currentPage = Math.max(0, Math.min(3, Math.round(Number(index))));
    for (var pageIndex = 0; pageIndex < pageGroups.length; pageIndex++) {
        for (var j = 0; j < pageGroups[pageIndex].length; j++) {
            var object = control(pageGroups[pageIndex][j], false);
            if (object) object.hidden = panelView ? pageIndex !== 4 : pageIndex !== currentPage;
        }
    }
    var selectedEngine = Math.round(uiValue('engine'));
    optionalSet('tab_core', selectedEngine === 0 ? 1 : 0);
    optionalSet('tab_motion', currentPage === 1 ? 1 : 0);
    optionalSet('tab_plaits', selectedEngine === 1 ? 1 : 0);
    optionalSet('tab_expanded', selectedEngine === 2 ? 1 : 0);
    optionalSet('panel_view_button',panelView===0 ? 1 : 0);
    optionalSet('perform_view_button',panelView===1 ? 1 : 0);
    for(var viewIndex=0;viewIndex<2;viewIndex++){
        var viewButton=control(viewIndex===0?'panel_view_button':'perform_view_button',false),selected=panelView===viewIndex;
        if(viewButton){
            viewButton.message('activebgcolor',selected?1:.245,selected?.69:.265,selected?.30:.28,1);
            viewButton.message('activebgoncolor',selected?1:.245,selected?.69:.265,selected?.30:.28,1);
            viewButton.message('activetextcolor',selected?.055:.95,selected?.060:.93,selected?.066:.875,1);
            viewButton.message('activetextoncolor',selected?.055:.95,selected?.060:.93,selected?.066:.875,1);
        }
    }
}

function panel_view(value) {
    var next=Number(value);if(!isFinite(next))return false;
    panelView=next>0?1:0;updatePage(currentPage);return true;
}

function register_page() {
    var args = arrayfromargs(arguments);
    var index = Number(args.shift());
    if (!isFinite(index) || index < 0 || index > 4 || index !== Math.floor(index)) return;
    for (var i = 0; i < args.length; i++) {
        var name = String(args[i]);
        if (pageGroups[index].indexOf(name) < 0) pageGroups[index].push(name);
    }
    updatePage(currentPage);
}

function page(index) {
    var value = Number(index);
    if (!isFinite(value)) return;
    var selected = Math.max(0, Math.min(3, Math.round(value)));
    var previousEngine = Math.round(uiValue('engine'));
    if(selected!==1 && previousEngine!==(selected===3?2:selected===2?1:0))speechInterrupt('Engine changed');
    // Core Motion is relevant only to the coupled engine. The shared amplitude
    // controls are outside all pages, so other engines never need this view.
    if (selected === 1 && Math.round(uiValue('engine')) !== 0) return;
    if (selected !== 1) {
        mutating++;
        try { setControl('engine', selected === 3 ? 2 : selected === 2 ? 1 : 0); }
        finally { mutating--; }
        sound_edit('engine');
    }
    updatePage(selected);
    refreshControlContext();
    if (selected !== 1 && previousEngine !== Math.round(uiValue('engine'))) queueAutoPlaySelection();
}

function engine_changed(value) {
    if (mutating) return;
    sequencerHalt('Engine changed');
    auditionInvalidate('engine changed', true);
    var engine = sanitize('engine', Number(value));
    mergePendingParameter('engine', engine);
    updatePage(currentPage === 1 && engine === 0 ? 1 : enginePage(engine));
    refreshControlContext();
}

function algorithm_changed(value) {
    var number = Number(value);
    var anchor = Math.round(number);
    optionalSet('shape_anchor', isFinite(number) && anchor >= 0 && anchor <= 6 && Math.abs(number - anchor) < 0.000001 ? anchor : 7);
    if (!mutating) refreshControlContext();
}

function capture_scene(index) {
    var selected = Math.round(Number(index));
    if (selected !== 0 && selected !== 1) return;
    try {
        var values = validate(capture());
        var materials = captureMaterials();
        if (selected === 0) { sceneA = values; sceneMaterialsA = materials; }
        else { sceneB = values; sceneMaterialsB = materials; }
        optionalSet('scene_morph', selected);
        notify('Scene ' + (selected === 0 ? 'A' : 'B') + ' captured.');
        if (typeof messnamed === 'function' && typeof jsarguments !== 'undefined') messnamed(String(jsarguments[1])+'-workspace-command','changed');
    } catch (err) {
        notify('Scene capture failed: ' + err.message);
    }
}

function interpolateScenes(amount) {
    if (!sceneA || !sceneB) throw new Error('Capture both scene A and scene B first');
    var a = validate(sceneA);
    var b = validate(sceneB);
    var values = {};
    for (var key in schema) {
        if (!own(schema, key)) continue;
        if (amount <= 0) values[key] = a[key];
        else if (amount >= 1) values[key] = b[key];
        else if (schema[key][2]) values[key] = amount < 0.5 ? a[key] : b[key];
        else if (logParameters.indexOf(key) >= 0 && a[key] > 0 && b[key] > 0) {
            values[key] = Math.exp(Math.log(a[key]) * (1 - amount) + Math.log(b[key]) * amount);
        } else values[key] = a[key] + (b[key] - a[key]) * amount;
    }
    return validate(values);
}

function discreteDifference(a, b) {
    for (var key in schema) if (own(schema, key) && schema[key][2] && a[key] !== b[key]) return true;
    return false;
}

function morph(value) {
    var number = Number(value);
    if (!isFinite(number)) return;
    sequencerHalt('Scene changed');
    speechInterrupt('Scene changed');
    cancelAutoPlaySelection();
    transportReflect();
    var amount = Math.max(0, Math.min(1, number));
    try {
        var values = interpolateScenes(amount);
        var materials = amount < 0.5 ? sceneMaterialsA : sceneMaterialsB;
        var materialChange = materials && JSON.stringify(materials) !== activeMaterialsSignature;
        if (materialChange) { transportCancelResume(); transportReflect(); }
        optionalSet('scene_morph', amount);
        // During the first fade, retain the scheduled deadline and use the newest state.
        // Continuous slider events therefore cannot postpone the transition indefinitely.
        if (transitionPhase === 'waiting' || transitionPhase === 'materials') {
            pendingValues = values;
            pendingMessage = 'Scene morph.';
            pendingScenes = null;
            pendingMaterials = materials;
        } else if (materialChange || discreteDifference(capture(), values)) {
            queueValues(values, materialChange ? 'Scene material changed — press PLAY when ready.' : 'Scene morph.', null, materials);
        } else {
            writeValues(values);
            // An existing settle/release Task still runs at its original deadline.
        }
    } catch (err) {
        notify('Morph failed: ' + err.message);
    }
}

function cancelHit() {
    hitGeneration++;
    cancelTask(hitTask);
    hitTask = null;
    hitHeld = false;
}

function emitGate() {
    lastGate = typeof sequencerState!=='undefined'&&sequencerState.running ? sequencerState.gate : heldNotes.length || manualHeld || hitHeld ? 1 : 0;
    outlet(2, lastGate);
}

function emitVelocity(value) {
    lastVelocity = Math.max(0, Math.min(1, value));
    outlet(4, lastVelocity);
}

function currentNote() {
    return heldNotes.length ? heldNotes[heldNotes.length - 1] : null;
}

function activateNote(note, retrigger) {
    if (note) {
        // Max parameter messages are emitted before the gate and impulse.
        soundHistoryMuted++;
        try { setControl('note', note.pitch); }
        finally { soundHistoryMuted--; }
        emitVelocity(note.velocity / 127.0);
    }
    emitGate();
    if (retrigger) outlet(3, 'bang');
}

function midi(pitch, velocity, channel) {
    if (externalInput) return;
    var p = Number(pitch), v = Number(velocity), ch = channel === undefined ? 1 : Number(channel);
    if (!isFinite(p) || !isFinite(v) || !isFinite(ch)) return;
    p = Math.round(p); v = Math.round(v); ch = Math.round(ch);
    if (p < 0 || p > 127 || v < 0 || v > 127 || ch < 1 || ch > 16) return;
    if(v>0)sequencerHalt('MIDI note took control');
    speechInterrupt('MIDI performance');
    cancelHit();
    var previous = currentNote();
    var previousKey = previous ? previous.channel + ':' + previous.pitch : '';
    var key = ch + ':' + p;
    // A repeated note-on replaces the same channel/pitch entry. One note-off releases it.
    for (var i = heldNotes.length - 1; i >= 0; i--) {
        if (heldNotes[i].pitch === p && heldNotes[i].channel === ch) heldNotes.splice(i, 1);
    }
    if (v > 0) {
        heldNotes.push({pitch:p, velocity:v, channel:ch});
        activateNote(currentNote(), true);
    } else {
        var next = currentNote();
        var nextKey = next ? next.channel + ':' + next.pitch : '';
        if (next && nextKey !== previousKey) activateNote(next, true);
        else emitGate();
        // Do not emit velocity zero: the last velocity must scale the release tail.
    }
}

function manual_gate(value) {
    if (mutating || externalInput) return;
    if(Number(value)>0)sequencerHalt('Manual HOLD took control');
    speechInterrupt('Manual HOLD');
    cancelHit();
    manualHeld = Number(value) > 0;
    optionalSet('gate', manualHeld ? 1 : 0);
    if (manualHeld && !currentNote()) emitVelocity(1.0);
    emitGate();
    if (manualHeld) outlet(3, 'bang');
}

function hit(durationMs) {
    if (externalInput) return null;
    sequencerHalt('HIT took control');
    speechInterrupt('Manual HIT');
    var duration=Number(durationMs);
    if(durationMs===undefined){
        duration=120;
        if(Math.round(uiValue('engine'))===1 && Math.round(uiValue('mode'))!==0)for(var si=0;si<2;si++){
            var side=si?'b':'a',bank=speechBank(side),word=speechCatalogWordIndex(bank,own(plaitsEffectiveM,side)?plaitsEffectiveM[side]:uiValue(side+'_morph'),true);
            if(Math.round(uiValue(side+'_model'))===7 && speechTriggered(side) && word>=0)duration=Math.max(duration,speechDuration(side,bank,word));
        }
    }
    if(!isFinite(duration))duration=120;
    duration=Math.max(1,Math.min(30000,duration));
    cancelHit();
    hitHeld = true;
    if (!currentNote()) emitVelocity(1.0);
    emitGate();
    outlet(3, 'bang');
    var generation = hitGeneration;
    hitTask = scheduleOnce(function () {
        if (generation !== hitGeneration) return;
        hitTask = null;
        hitHeld = false;
        emitGate();
    }, duration);
    return generation;
}

function panic() {
    transportRequest(0);
    cancelHit();
    if (typeof messnamed === 'function' && typeof jsarguments !== 'undefined') {
        messnamed(String(jsarguments[1]) + '-expanded-cancel-recording', 'bang');
    }
    heldNotes = [];
    manualHeld = false;
    optionalSet('gate', 0);
    emitGate();
    notify('Held notes cleared.');
}

// Hardware source selection is session state, independent of sound presets.
function external_input(value) {
    var n = Number(value);
    if (!isFinite(n)) return;
    var next = n > 0;
    if (next !== externalInput) {
        panic();
        externalInput = next;
    }
    refreshControlContext();
}

function mode_changed(value) {
    if (mutating) return;
    sequencerHalt('Play mode changed');
    speechInterrupt('Play mode changed');
    var mode = sanitize('mode', Number(value));
    mergePendingParameter('mode', mode);
    cancelHit();
    emitGate();
    refreshControlContext();
}

function sanitizeLegacy(name, value) {
    // Formats 1–6 had no destinations beyond 132. Clamp corrupt/out-of-range
    // old route values using their old range, never into a newly added target.
    if (/^gm_route[1-8]_target$/.test(name) && typeof value === 'number' && isFinite(value)) {
        value = Math.min(legacyGlobalTargetMax, value);
    }
    if (/^gm_route[1-8]_source$/.test(name) && typeof value === 'number' && isFinite(value)) value = Math.min(4, value);
    return sanitize(name, value);
}

function importLegacy(values) {
    if (!values || typeof values !== 'object') throw new Error('Missing legacy parameters');
    var result = clone(base);
    for (var vocal in vocalLegacyDefaults) if (own(vocalLegacyDefaults,vocal)) result[vocal]=vocalLegacyDefaults[vocal];
    for (var i = 0; i < legacyParameters.length; i++) {
        var key = legacyParameters[i];
        if (!own(values, key)) throw new Error('Missing legacy parameter: ' + key);
        result[key] = sanitizeLegacy(key, values[key]);
    }
    result.engine = 1;
    return validate(result);
}

function importVersion2(values) {
    if (!values || typeof values !== 'object') throw new Error('Missing version 2 parameters');
    var result = clone(base);
    for (var vocal in vocalLegacyDefaults) if (own(vocalLegacyDefaults,vocal)) result[vocal]=vocalLegacyDefaults[vocal];
    for (var i = 0; i < v2Parameters.length; i++) {
        var key = v2Parameters[i];
        if (!own(values, key)) throw new Error('Missing version 2 parameter: ' + key);
        result[key] = sanitizeLegacy(key, values[key]);
    }
    result.engine = Math.min(1, result.engine);
    return validate(result);
}

function importVersion3(values) {
    if (!values || typeof values !== 'object' || values instanceof Array) throw new Error('Version 3 parameters are required');
    var result = clone(base);
    for (var vocal in vocalLegacyDefaults) if (own(vocalLegacyDefaults,vocal)) result[vocal]=vocalLegacyDefaults[vocal];
    for (var i = 0; i < v3Parameters.length; i++) {
        var key = v3Parameters[i];
        if (!own(values, key)) throw new Error('Missing version 3 parameter: ' + key);
        result[key] = sanitizeLegacy(key, values[key]);
    }
    // Old files and scenes acquire disabled routes, preserving their sound.
    return validate(result);
}

function importVersion4(values) {
    if (!values || typeof values !== 'object' || values instanceof Array) throw new Error('Version 4 parameters are required');
    var result=clone(base);
    for (var vocal in vocalLegacyDefaults) if (own(vocalLegacyDefaults,vocal)) result[vocal]=vocalLegacyDefaults[vocal];
    for (var i=0;i<v4Parameters.length;i++) {
        var key=v4Parameters[i];
        if (!own(values,key)) throw new Error('Missing version 4 parameter: '+key);
        result[key]=sanitizeLegacy(key,values[key]);
    }
    return validate(result);
}

function importVersion5(values) {
    if (!values || typeof values!=='object' || values instanceof Array) throw new Error('Version 5 parameters are required');
    var result=clone(base);
    for (var vocal in vocalLegacyDefaults) if (own(vocalLegacyDefaults,vocal)) result[vocal]=vocalLegacyDefaults[vocal];
    for (var i=0;i<v5Parameters.length;i++) {
        var key=v5Parameters[i];
        if (!own(values,key)) throw new Error('Missing version 5 parameter: '+key);
        result[key]=sanitizeLegacy(key,values[key]);
    }
    return validate(result);
}

function importVersion6(values) {
    if (!values || typeof values!=='object' || values instanceof Array) throw new Error('Version 6 parameters are required');
    var result=clone(base);
    for (var i=0;i<v6Parameters.length;i++) {
        var key=v6Parameters[i];
        if (!own(values,key)) throw new Error('Missing version 6 parameter: '+key);
        result[key]=sanitizeLegacy(key,values[key]);
    }
    return validate(result);
}

function importVersion7(values) {
    if (!values || typeof values!=='object' || values instanceof Array) throw new Error('Version 7 parameters are required');
    var result=clone(base);
    for (var i=0;i<v7Parameters.length;i++) {
        var key=v7Parameters[i],value=values[key];
        if (!own(values,key)) throw new Error('Missing version 7 parameter: '+key);
        // Version 7 already includes all 138 destinations, but only four sources.
        if (/^gm_route[1-8]_source$/.test(key) && typeof value==='number' && isFinite(value)) value=Math.min(4,value);
        result[key]=sanitize(key,value);
    }
    return validate(result);
}

function importVersion8(values) {
    if(!values||typeof values!=='object'||values instanceof Array)throw new Error('Version 8 parameters are required');
    var result=clone(base);
    for(var i=0;i<v8Parameters.length;i++){
        var key=v8Parameters[i];
        if(!own(values,key))throw new Error('Missing version 8 parameter: '+key);
        result[key]=sanitize(key,values[key]);
    }
    // Ignore unknown future fields in old documents. Playback-only state is
    // never imported; all additions have the declared silent defaults.
    return validate(result);
}

function decodePreset(data, filename) {
    if (!data || typeof data !== 'object' || !data.parameters) throw new Error('Choose a Complex Dual Oscillator sound JSON file');
    if (own(data, 'engine_models') && data.engine_models !== 16) throw new Error('This sound expects a different Plaits model set');
    if (data.format === 'dual-oscillator/1') {
        return {values:importLegacy(data.parameters), scenes:{a:null,b:null}};
    }
    var old = data.format === 'dual-oscillator/2';
    var v3 = data.format === 'dual-oscillator/3';
    var v4 = data.format === 'dual-oscillator/4';
    var v5 = data.format === 'dual-oscillator/5';
    var v6 = data.format === 'dual-oscillator/6';
    var v7 = data.format === 'dual-oscillator/7';
    var v8 = data.format === 'dual-oscillator/8';
    if (!old && !v3 && !v4 && !v5 && !v6 && !v7 && !v8 && data.format !== 'dual-oscillator/9') throw new Error('Unsupported sound format');
    var reader = old ? importVersion2 : v3 ? importVersion3 : v4 ? importVersion4 : v5 ? importVersion5 : v6 ? importVersion6 : v7 ? importVersion7 : v8 ? importVersion8 : validate;
    var values = reader(data.parameters);
    if (!old && filename && (data.materials || data.scene_materials_a || data.scene_materials_b)) {
        var gm = materialsManager(true);
        var fields = ['materials','scene_materials_a','scene_materials_b'];
        for (var mi = 0; mi < fields.length; mi++) if (data[fields[mi]]) {
            data[fields[mi]] = JSON.parse(gm.resolve_state(JSON.stringify(data[fields[mi]]), filename));
        }
    }
    // Validate every scene before queuing any parameter mutation.
    var a = data.scene_a === undefined || data.scene_a === null ? null : reader(data.scene_a);
    var b = data.scene_b === undefined || data.scene_b === null ? null : reader(data.scene_b);
    var material = old ? null : validateMaterials(data.materials);
    var ma = old ? null : validateMaterials(data.scene_materials_a);
    var mb = old ? null : validateMaterials(data.scene_materials_b);
    return {values:values, scenes:{a:a,b:b,ma:ma,mb:mb}, materials:material};
}

// Legacy Max File string calls have a per-call length limit. JSON escapes keep
// every write ASCII, so chunk boundaries cannot split a UTF-8 character or a
// UTF-16 surrogate pair. Unicode paths still round-trip through JSON.parse.
function writePresetText(file, content) {
    content = content.replace(/[\u007f-\uffff]/g, function (c) {
        return '\\u' + ('0000' + c.charCodeAt(0).toString(16)).slice(-4);
    });
    for (var at = 0; at < content.length; at += 4096) {
        var chunk = content.slice(at, at + 4096), before = file.position;
        file.writestring(chunk);
        if (file.position - before !== chunk.length) throw new Error('The sound file could not be written completely');
    }
}

// Read bytes rather than separately decoded strings: external UTF-8 JSON can
// contain a multibyte character spanning two reads. Retain up to three bytes
// until the next chunk and reject malformed/truncated text before any restore.
function readPresetText(file) {
    var parts = [], carry = [];
    file.position = 0;
    while (file.position < file.eof) {
        var before = file.position, bytes = file.readbytes(Math.min(4096, file.eof - before));
        if (!(bytes instanceof Array) || !bytes.length || file.position <= before) throw new Error('The sound file could not be read completely');
        carry = carry.concat(bytes);
        var chars = [], at = 0;
        while (at < carry.length) {
            var first = Number(carry[at]), count, code;
            if (first >= 0 && first < 128) { chars.push(String.fromCharCode(first)); at++; continue; }
            if (first >= 194 && first <= 223) { count = 2; code = first & 31; }
            else if (first >= 224 && first <= 239) { count = 3; code = first & 15; }
            else if (first >= 240 && first <= 244) { count = 4; code = first & 7; }
            else throw new Error('The sound file is not valid UTF-8');
            if (at + count > carry.length) break;
            for (var i = 1; i < count; i++) {
                var next = Number(carry[at + i]);
                if (next < 128 || next > 191) throw new Error('The sound file is not valid UTF-8');
                code = code * 64 + (next & 63);
            }
            if (code < (count === 2 ? 128 : count === 3 ? 2048 : 65536) || code > 1114111 || (code >= 55296 && code <= 57343)) {
                throw new Error('The sound file is not valid UTF-8');
            }
            if (code <= 65535) chars.push(String.fromCharCode(code));
            else { code -= 65536; chars.push(String.fromCharCode(55296 + (code >> 10), 56320 + (code & 1023))); }
            at += count;
        }
        parts.push(chars.join('')); carry = carry.slice(at);
    }
    if (carry.length) throw new Error('The sound file ends inside a UTF-8 character');
    return parts.join('').replace(/^\ufeff/, '');
}

// Save requests are immutable snapshots. The Node worker stages and verifies
// every WAV and the JSON, then atomically replaces only the final JSON.
var saveBundleReady = false, saveBundleSerial = 0, saveBundleJobs = {}, saveBundleQueue = [], workspacePrepareQueue = [];
var saveBundleSession = new Date().getTime().toString(36) + '-' + Math.floor(Math.random()*1000000000).toString(36);
function save_status(token) {return own(saveBundleJobs,String(token))?saveBundleJobs[String(token)].status:'unknown';}
function save_error(token) {return own(saveBundleJobs,String(token))?saveBundleJobs[String(token)].error:'';}
function saveBundleSend(job) {
    var bridge=control('save_bundle_node',false);
    if(!bridge)throw new Error('The save worker is not available');
    bridge.message('commit',job.requestPath);
}
function saveBundleComplete(token,ok,message,pathsJson) {
    var job=saveBundleJobs[String(token)];if(!job||job.status!=='pending')return;
    job.status=ok?'saved':'failed';job.error=ok?'':String(message||'Save failed');
    if(ok){var g=materialsManager(false);if(g&&typeof g.bundle_committed==='function'&&pathsJson){try{g.bundle_committed(pathsJson);}catch(ignored){}}}
    if(job.replyBus&&typeof messnamed==='function')messnamed(job.replyBus,ok?'saved':'failed',job.replyToken,job.error);
    if(!job.silent)notify(ok?'Sound, scenes and audio saved. Keep the WAV sidecars with the JSON.':'Save failed: '+job.error);
    // Retain recent completion statuses without accumulating autosave snapshots.
    job.document=null;
    var keys=[],key;for(key in saveBundleJobs)if(own(saveBundleJobs,key)&&saveBundleJobs[key].status!=='pending')keys.push(key);
    while(keys.length>64)delete saveBundleJobs[keys.shift()];
}
function save_bundle_event() {
    var args=arrayfromargs(arguments),event=String(args.shift());
    if(event==='ready'){
        saveBundleReady=true;
        var waiting=saveBundleQueue;saveBundleQueue=[];
        for(var i=0;i<waiting.length;i++){try{saveBundleSend(waiting[i]);}catch(error){saveBundleComplete(waiting[i].token,false,error.message);}}
        var prepares=workspacePrepareQueue;workspacePrepareQueue=[];
        for(var j=0;j<prepares.length;j++)workspace_prepare(prepares[j][0],prepares[j][1],prepares[j][2]);
    }
    else if(event==='saved')saveBundleComplete(String(args[0]),true,'',String(args[1]||'[]'));
    else if(event==='failed')saveBundleComplete(String(args[0]),false,args.slice(1).join(' '));
    else if((event==='workspace_ready'||event==='workspace_failed')&&typeof messnamed==='function'){
        var bus=String(args.shift());
        if(event==='workspace_ready')messnamed(bus,'workspace_ready',String(args[0]||''),String(args[1]||''),String(args[2]||''));
        else messnamed(bus,'workspace_failed',args.join(' '));
    }
}
function workspace_prepare(sessionId,replyBus,recoveryRoot) {
    var bridge=control('save_bundle_node',false);
    if(!bridge)throw new Error('The save worker is not available');
    if(!saveBundleReady){workspacePrepareQueue.push([String(sessionId),String(replyBus),recoveryRoot?String(recoveryRoot):'']);return true;}
    bridge.message('workspace_prepare',String(sessionId),String(replyBus),recoveryRoot?String(recoveryRoot):'');return true;
}
function workspace_document() {
    var g=materialsManager(false);
    if(g&&g.busy)throw new Error('Wait for the material edit or recording to finish');
    var data={format:'dual-oscillator/9',version:'0.12.0',engine_models:16,parameters:validate(capture()),
              scene_a:sceneA?validate(sceneA):null,scene_b:sceneB?validate(sceneB):null,
              materials:g?validateMaterials(JSON.parse(g.snapshot())):null,
              scene_materials_a:sceneMaterialsA?validateMaterials(sceneMaterialsA):null,
              scene_materials_b:sceneMaterialsB?validateMaterials(sceneMaterialsB):null};
    return JSON.stringify(data);
}
function save_snapshot_to(filename,documentJson,replyBus,replyToken) {
    filename=String(filename||'');if(!filename)return null;
    var token=saveBundleSession+'-'+(++saveBundleSerial),file=null;
    var job={token:token,status:'pending',error:'',replyBus:replyBus?String(replyBus):'',replyToken:replyToken===undefined?token:String(replyToken),silent:!!replyBus};
    saveBundleJobs[token]=job;
    try{
        if(!control('save_bundle_node',false))throw new Error('The save worker is not available');
        var data=JSON.parse(String(documentJson));
        data.parameters=validate(data.parameters);
        if(data.scene_a)data.scene_a=validate(data.scene_a);if(data.scene_b)data.scene_b=validate(data.scene_b);
        var g=materialsManager(false),prepared={states:{materials:null,scene_materials_a:null,scene_materials_b:null},assets:[],bindings:[]};
        var states={materials:data.materials||null,scene_materials_a:data.scene_materials_a||null,scene_materials_b:data.scene_materials_b||null};
        if(g){if(g.busy)throw new Error('Wait for the material edit or recording to finish');if(typeof g.prepare_bundle_save!=='function')throw new Error('Reload the updated material manager before saving');prepared=JSON.parse(g.prepare_bundle_save(filename,JSON.stringify(states),token));}
        else if(states.materials||states.scene_materials_a||states.scene_materials_b)throw new Error('The material manager is not available');
        data.materials=prepared.states.materials;data.scene_materials_a=prepared.states.scene_materials_a;data.scene_materials_b=prepared.states.scene_materials_b;
        var split=Math.max(filename.lastIndexOf('/'),filename.lastIndexOf('\\'),filename.lastIndexOf(':'));
        var requestPath=(split<0?'':filename.slice(0,split+1))+'.dualosc-save-'+token+'.request.json';
        var request={format:'dual-oscillator-save/1',token:token,destination:filename,document:data,assets:prepared.assets,bindings:prepared.bindings};
        file=new File(requestPath,'write');if(!file.isopen)throw new Error('Save folder could not be opened');file.eof=0;file.position=0;writePresetText(file,JSON.stringify(request));file.close();file=null;
        job.requestPath=requestPath;
        if(saveBundleReady)saveBundleSend(job);else saveBundleQueue.push(job);
    }catch(error){if(file&&file.isopen)file.close();saveBundleComplete(token,false,error.message);}
    return token;
}
function workspace_save_to(filename,extraJson,replyBus,replyToken) {
    try{var data=JSON.parse(workspace_document()),extra=JSON.parse(String(extraJson||'{}'));if(!extra||typeof extra!=='object'||extra instanceof Array)throw new Error('Workspace data must be an object');data.workspace=extra;return save_snapshot_to(filename,JSON.stringify(data),replyBus,replyToken);}
    catch(error){if(replyBus&&typeof messnamed==='function')messnamed(String(replyBus),'failed',String(replyToken||''),String(error.message||error));else notify('Save failed: '+error.message);return null;}
}
function save_to() {
    var filename=arrayfromargs(arguments).join(' ');if(!filename)return null;
    try{return save_snapshot_to(filename,workspace_document());}catch(error){notify('Save failed: '+error.message);return null;}
}

function load_from() {
    var filename = arrayfromargs(arguments).join(' ');
    if (!filename) return;
    transportCancelResume(); transportReflect();
    var file = null;
    try {
        file = new File(filename, 'read');
        if (!file.isopen) throw new Error('File could not be opened');
        if (file.eof > 67108864) throw new Error('The selected file is too large (64 MB sound limit)');
        var content = readPresetText(file);
        file.close();
        var decoded = decodePreset(JSON.parse(content), filename);
        queueValues(decoded.values, decoded.materials ? 'Sound materials loaded — press PLAY when ready.' : 'Saved sound loaded.', decoded.scenes, decoded.materials);
    } catch (err) {
        if (file && file.isopen) file.close();
        notify('Load failed: ' + err.message);
    }
}

function init(startupFactory) {
    sequencerReset();
    speechInterrupt('Instrument initialized');
    plaitsEffectiveH={};plaitsEffectiveM={};speechEffective={};speechBaseBanks={};speechMenuCache={};
    autoPlayReady = false;
    autoPlaySelections = {};
    transportAlive = true;
    transportEngineReflected = null;
    transportCancelResume(); transportOperation = null;
    soundHistoryCancelGesture(); soundUndoStack = []; soundRedoStack = []; soundObserved = null; pendingSoundHistory = null;
    var requested = Number(startupFactory);
    var selected = isFinite(requested) && requested >= 0 && requested < factories.length && requested === Math.floor(requested) ? requested : 0;
    uiContextCache = {};
    controlObjectCache = {};
    cancelTask(speechContextTask);speechContextTask=null;
    cancelTask(applyTask); cancelTask(releaseTask);
    applyTask = null; releaseTask = null;
    transitionGeneration++;
    transitionPhase = 'idle'; pendingValues = null; pendingScenes = null; pendingMaterials = null;
    materialRestoreSignature = null; materialWaitStarted = 0;
    mutating++;
    try {
        transportWrite(0);
        control('master').message('float', -18.0);
        panelView=0;control('view').message('int', 0);
        optionalSet('scene_morph', 0);
        optionalSet('auto_play', 1);
        autoPlayReflect();
    } finally { mutating--; }
    panic();
    emitVelocity(1.0);
    sceneA = factoryValues(0);
    sceneB = factoryValues(1);
    sceneMaterialsA = null; sceneMaterialsB = null;
    updatePage(enginePage(factoryValues(selected).engine));
    refreshControlContext();
    factory(selected);
}

function notifydeleted() {
    autoPlayReady = false;
    try { var workspace=host.patcher.getnamed('workspace_recovery'); if(workspace && workspace.js) workspace.js.flush_on_close(); } catch (ignored) {}
    transportCancelResume(); transportOperation = null; transportAlive = false;
    soundHistoryCancelGesture(); pendingSoundHistory = null;
    transitionGeneration++;
    cancelTask(applyTask); cancelTask(releaseTask);
    cancelTask(speechContextTask);speechContextTask=null;
    controlObjectCache={};
    applyTask = null; releaseTask = null;
    pendingValues = null;
    pendingMaterials = null;
    cancelHit();
    heldNotes = [];
    manualHeld = false;
}
