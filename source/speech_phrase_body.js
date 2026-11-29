/* Fixed-vocabulary phrase reader. No new DSP instances or audio caches. */
var speechPhraseRunning=false,speechPhraseInternal=0,speechPhraseGeneration=0;
var speechPhraseTask=null,speechPhrasePlan=null,speechPhrasePosition=0,speechPhraseOwnedHit=-1;
var speechPhraseDraft='',speechPhraseDraftDirty=false,speechPhraseStatus='Ready. Build a phrase from the 92 built-in words.';
var speechPhraseEvents=[];
function speechPhraseValue(key){return pendingValues&&own(pendingValues,key)?pendingValues[key]:uiValue(key);}
function speechPhraseQueue(next,message,key){
    var before=pendingSoundHistory&&pendingSoundHistory.kind==='edit'?clone(pendingSoundHistory.before):capture();
    queueValues(next,message,null,null,{kind:'edit',before:before,key:key});
}
function speechPhraseEditReady(){
    if(transitionPhase==='idle'&&!pendingValues)return true;
    speechPhraseStatus='Wait for the current sound update before editing phrase settings.';
    speech_phrase_reflect(true);
    return false;
}

function speechPhraseFlatWord(id) {
    var n=Number(id),offset=0;
    if(!isFinite(n)||n!==Math.floor(n)||n<0||n>=92)return null;
    for(var bank=0;bank<speechCatalog.banks.length;bank++){
        var count=speechCatalog.banks[bank].words.length;
        if(n<offset+count)return {bank:bank,index:n-offset,id:n,word:speechCatalog.banks[bank].words[n-offset]};
        offset+=count;
    }
    return null;
}
function speechPhraseAppliedText() {
    var words=[],length=Math.round(speechPhraseValue('sp_phrase_length'));
    for(var i=1;i<=length;i++){
        var entry=speechPhraseFlatWord(speechPhraseValue('sp_phrase_word'+i));
        words.push(entry ? entry.word.label : '-');
    }
    return words.join(' ');
}
function speechPhraseRecord(event) {
    speechPhraseEvents.push(event);
    if(speechPhraseEvents.length>64)speechPhraseEvents.shift();
}
function speech_phrase_reflect(preserveDraft) {
    if(typeof speechCatalog==='undefined'||!own(schema,'sp_phrase_length'))return;
    if(!speechPhraseDraftDirty&&!preserveDraft)speechPhraseDraft=speechPhraseAppliedText();
    var side=Math.round(speechPhraseValue('sp_phrase_side'))?'b':'a';
    var ready=Math.round(uiValue('engine'))===1&&Math.round(uiValue(side+'_model'))===7&&
        Math.round(uiValue('mode'))===1&&uiValue(side+'_speech_words')!==0&&!externalInput;
    var data={side:side,gap:speechPhraseValue('sp_phrase_gap'),loop:speechPhraseValue('sp_phrase_loop'),
        length:speechPhraseValue('sp_phrase_length'),draft:speechPhraseDraft,dirty:speechPhraseDraftDirty,
        applied:speechPhraseAppliedText(),running:speechPhraseRunning,position:speechPhrasePosition,
        ready:ready,status:speechPhraseStatus,playing:uiValue('play')>0};
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined')
        messnamed(String(jsarguments[1])+'-speech-phrase-state','phrase_state',JSON.stringify(data));
}
function speech_phrase_query(){speech_phrase_reflect();}
function speechPhraseChanged(){
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined')messnamed(String(jsarguments[1])+'-workspace-command','changed');
}
function cancelSpeechPhrase(reason) {
    if(speechPhraseInternal)return;
    var wasRunning=speechPhraseRunning;
    speechPhraseGeneration++;
    cancelTask(speechPhraseTask);speechPhraseTask=null;speechPhraseRunning=false;speechPhrasePlan=null;
    if(typeof cancelSpeechAudition==='function')cancelSpeechAudition();
    if(speechPhraseOwnedHit===hitGeneration){cancelHit();emitGate();}
    speechPhraseOwnedHit=-1;
    if(wasRunning){speechPhraseStatus=reason||'Phrase stopped.';speechPhraseRecord({event:'stop',at:new Date().getTime(),reason:speechPhraseStatus});}
    speech_phrase_reflect();
}
function speech_phrase_open(side) {
    var wanted=String(side)==='b'||Number(side)===1?1:0;
    if(uiValue('sp_phrase_side')!==wanted&&speech_phrase_param('sp_phrase_side',wanted)===false)return false;
    speech_phrase_reflect();
    if(typeof messnamed==='function'&&typeof jsarguments!=='undefined')messnamed(String(jsarguments[1])+'-speech-phrase-open','bang');
}
function speech_phrase_draft() {
    var args=arrayfromargs(arguments);if(args[0]==='text')args.shift();
    var text=args.join(' ');
    if(text.length>512){speechPhraseStatus='Use up to 512 characters and 16 words.';speech_phrase_reflect();return false;}
    if(text===speechPhraseDraft)return true;
    speechPhraseDraft=text;speechPhraseDraftDirty=true;speechPhraseChanged();speech_phrase_reflect();return true;
}
function speechPhraseParse(text) {
    var tokens=String(text).toLowerCase().replace(/[.,!?;:]/g,' ').replace(/\s+/g,' ').replace(/^\s+|\s+$/g,'').split(' ');
    if(!tokens[0]||tokens.length>16)throw Error('Use 1–16 words. A hyphen adds a half-second pause.');
    var map={},offset=0,aliases={'0':'zero','1':'one','2':'two','3':'three','4':'four','5':'five','6':'six','7':'seven','8':'eight','9':'nine','10':'ten','x-ray':'xray','juliett':'juliet'};
    for(var b=0;b<speechCatalog.banks.length;b++){
        var words=speechCatalog.banks[b].words;
        for(var w=0;w<words.length;w++)map[words[w].name]=offset+w;
        offset+=words.length;
    }
    var ids=[],unknown=[];
    for(var i=0;i<tokens.length;i++){
        var word=tokens[i];if(own(aliases,word))word=aliases[word];
        if(word==='-')ids.push(-1);
        else if(own(map,word))ids.push(map[word]);
        else unknown.push(tokens[i]);
    }
    if(unknown.length)throw Error('Outside the built-in vocabulary: '+unknown.join(', ')+'. Use the word menus or recorded/imported audio.');
    if(!ids.some(function(id){return id>=0;}))throw Error('Include at least one spoken word.');
    return ids;
}
function speech_phrase_apply() {
    if(!speechPhraseEditReady())return false;
    var ids;
    try{ids=speechPhraseParse(speechPhraseDraft);}catch(e){speechPhraseStatus=e.message;speech_phrase_reflect();return false;}
    cancelSpeechPhrase('Phrase edited.');
    var next=pendingValues?clone(pendingValues):capture();next.sp_phrase_length=ids.length;
    for(var i=1;i<=16;i++)next['sp_phrase_word'+i]=i<=ids.length?ids[i-1]:-1;
    speechPhraseDraftDirty=false;speechPhraseStatus='Phrase applied. Press PLAY PHRASE when ready.';
    speechPhraseQueue(next,'Phrase applied.','speech_phrase');
    speechPhraseChanged();speech_phrase_reflect();return true;
}
function speech_phrase_insert(bank,index) {
    var word=speechCatalogWord(bank,index);
    if(!word){speechPhraseStatus='Choose a word to insert.';speech_phrase_reflect();return false;}
    var current=String(speechPhraseDraft).replace(/^\s+|\s+$/g,'');
    if(current&&current.split(/\s+/).length>=16){speechPhraseStatus='The phrase already contains 16 words.';speech_phrase_reflect();return false;}
    return speech_phrase_draft((current?current+' ':'')+word.label);
}
function speech_phrase_param(key,value) {
    key=String(key);
    if(['sp_phrase_side','sp_phrase_gap','sp_phrase_loop'].indexOf(key)<0)return false;
    if(!speechPhraseEditReady())return false;
    var clean;try{clean=sanitize(key,Number(value));}catch(e){speechPhraseStatus=e.message;speech_phrase_reflect();return false;}
    if(speechPhraseValue(key)===clean)return true;
    cancelSpeechPhrase('Phrase setting changed.');
    var next=pendingValues?clone(pendingValues):capture();next[key]=clean;
    speechPhraseQueue(next,'Phrase setting changed.',key);return true;
}
function speech_phrase_prepare() {
    if(!speechPhraseEditReady())return false;
    cancelSpeechPhrase('Preparing the speech voice.');
    var side=Math.round(speechPhraseValue('sp_phrase_side'))?'b':'a',next=pendingValues?clone(pendingValues):capture();
    next.engine=1;next.mode=1;next[side+'_model']=7;next[side+'_speech_words']=1;
    next.c_attack=5;next.c_decay=100;next.c_sustain=1;next.c_release=100;
    if(Math.round(next[side+'_target'])===0||Math.round(next[side+'_target'])===2)next[side+'_depth']=0;
    for(var route=1;route<=globalRouteCount;route++){
        var stem='gm_route'+route+'_',target=globalTargets[Math.round(next[stem+'target'])];
        if(target&&(target.key===side+'_harmonics'||target.key===side+'_morph'))next[stem+'enabled']=0;
    }
    speechPhraseStatus='Clear words prepared: Keys, sustaining amp, and Voice/Word motion off for this target. Press PLAY PHRASE.';
    speechPhraseQueue(next,'Clear speech words prepared. Playback is unchanged.','speech_phrase_prepare');
    return true;
}
function speech_phrase_play() {
    cancelSpeechPhrase('Starting a new phrase.');
    if(speechPhraseDraftDirty){speechPhraseStatus='Apply the unfinished phrase before playing it.';speech_phrase_reflect();return false;}
    var side=Math.round(uiValue('sp_phrase_side'))?'b':'a';
    if(externalInput||Math.round(uiValue('engine'))!==1||Math.round(uiValue(side+'_model'))!==7||Math.round(uiValue('mode'))!==1||uiValue(side+'_speech_words')===0){
        speechPhraseStatus='Choose PREPARE CLEAR WORDS first. Phrase playback needs Keys / Word controls and Manual or MIDI input.';speech_phrase_reflect();return false;
    }
    if(transitionPhase!=='idle'||transportUpdating()){speechPhraseStatus='Wait for the sound update before starting the phrase.';speech_phrase_reflect();return false;}
    var localMotion=uiValue(side+'_depth')!==0&&(Math.round(uiValue(side+'_target'))===0||Math.round(uiValue(side+'_target'))===2);
    if(localMotion||motionMayMove(side+'_harmonics')||motionMayMove(side+'_morph')){
        speechPhraseStatus='Voice/Word motion changes word identity. Use PREPARE CLEAR WORDS or disable those routes first.';speech_phrase_reflect();return false;
    }
    var ids=[],length=Math.round(uiValue('sp_phrase_length'));
    for(var i=1;i<=length;i++)ids.push(Math.round(uiValue('sp_phrase_word'+i)));
    if(!ids.some(function(id){return !!speechPhraseFlatWord(id);})){speechPhraseStatus='Include at least one spoken word.';speech_phrase_reflect();return false;}
    transportRequest(1);
    if(uiValue('play')<=0)return false;
    speechPhrasePlan={side:side,ids:ids,gap:uiValue('sp_phrase_gap'),loop:uiValue('sp_phrase_loop')>0};
    speechPhraseRunning=true;speechPhrasePosition=0;speechPhraseStatus='Phrase playing through the A+B mix.';
    var generation=++speechPhraseGeneration;
    speechPhraseRecord({event:'start',at:new Date().getTime(),side:side,words:ids.slice()});
    speech_phrase_reflect();speechPhraseTask=scheduleOnce(function(){speechPhraseTask=null;speechPhraseTick(generation);},100);return true;
}
function speechPhraseTick(generation) {
    if(!speechPhraseRunning||generation!==speechPhraseGeneration||!transportAlive||uiValue('play')<=0)return;
    var plan=speechPhrasePlan;
    if(speechPhrasePosition>=plan.ids.length){
        if(plan.loop)speechPhrasePosition=0;
        else{speechPhraseRunning=false;speechPhrasePlan=null;speechPhraseOwnedHit=-1;speechPhraseStatus='Phrase finished.';speechPhraseRecord({event:'finish',at:new Date().getTime()});speech_phrase_reflect();return;}
    }
    var slot=speechPhrasePosition++,id=plan.ids[slot];speech_phrase_reflect();
    if(id<0){speechPhraseTask=scheduleOnce(function(){speechPhraseTask=null;speechPhraseTick(generation);},500+plan.gap);return;}
    var error=null,result;
    speechPhraseInternal++;
    try{
        result=speech_phrase_step_audition(plan.side,id,function(info){
            if(!speechPhraseRunning||generation!==speechPhraseGeneration)return;
            speechPhraseOwnedHit=info.hit_generation;
            speechPhraseRecord({event:'word',at:new Date().getTime(),slot:slot,id:id,bank:info.bank,word:info.word,duration_ms:info.duration_ms});
            speechPhraseStatus='Word '+(slot+1)+' / '+plan.ids.length+' · '+speechPhraseFlatWord(id).word.label;
            speech_phrase_reflect();
            speechPhraseTask=scheduleOnce(function(){speechPhraseTask=null;speechPhraseTick(generation);},info.duration_ms+plan.gap+50);
        });
    }catch(e){error=e;}
    finally{speechPhraseInternal--;}
    if(error||result===false)cancelSpeechPhrase('Phrase could not play: '+(error?error.message:'voice is no longer ready.'));
}
function speech_phrase_stop(){cancelSpeechPhrase('Phrase stopped.');transport_stop();speech_phrase_reflect();}
function speech_phrase_workspace_state(){return {version:1,text:speechPhraseDraft,dirty:!!speechPhraseDraftDirty};}
function speech_phrase_restore_workspace(value){
    if(value&&(value.version!==1||typeof value.text!=='string'||value.text.length>512||typeof value.dirty!=='boolean'))throw Error('Invalid speech phrase draft.');
    cancelSpeechPhrase('Workspace restored.');
    if(value){
        speechPhraseDraft=value.text;speechPhraseDraftDirty=value.dirty;
    }else{speechPhraseDraftDirty=false;speechPhraseDraft=speechPhraseAppliedText();}
    speechPhraseStatus='Workspace phrase restored; playback stays stopped.';speech_phrase_reflect();
}
