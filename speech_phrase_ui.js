/* Phrase-editor UI. Parent controller owns sound state and playback. */
autowatch=1;inlets=1;outlets=0;
var phraseBanks=[{"label":"Colors","words":["Red","Orange","Yellow","Green","Blue","Indigo","Violet"]},{"label":"Numbers 0\u201310","words":["Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine","Ten"]},{"label":"Letters A\u2013Z","words":["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"]},{"label":"Phonetic alphabet","words":["Alpha","Bravo","Charlie","Delta","Echo","Foxtrot","Golf","Hotel","India","Juliet","Kilo","Lima","Mike","November","Oscar","Papa","Quebec","Romeo","Sierra","Tango","Uniform","Victor","Whiskey","X-ray","Yankee","Zulu"]},{"label":"Synthesis terms","words":["Analog","Circuit","Clock","Control","Digital","Electronic","Filter","Frequency","Generator","Instrument","Knob","Machine","Modular","Modulator","Operator","Oscillator","Patch","Sequencer","Synthesizer","VCA","Voltage","Waveform"]}];
var host=this,parentId=String(jsarguments[1]),reflecting=0,insertBank=0,insertWord=0;
var shownText=null,keyTask=null,alive=true,lastState=null;
function object(name){try{return host.patcher.getnamed(name);}catch(e){return null;}}
function parent(){if(!alive)return;var a=arrayfromargs(arguments);a.unshift(parentId+'-expanded-host-command');messnamed.apply(null,a);}
function set(name,value){var o=object(name);if(o)o.message('set',value);}
function label(name,text){var o=object(name);if(o)o.message('set',String(text));}
function phrase_state(json){
    var data;try{data=JSON.parse(String(json));}catch(e){return;}
    if(!data||typeof data.draft!=='string')return;
    lastState=data;reflecting++;
    try{
        set('phrase_side',data.side==='b'?1:0);set('phrase_gap',data.gap);set('phrase_loop',data.loop?1:0);
        if(shownText!==data.draft){set('phrase_text',data.draft);shownText=data.draft;}
        label('phrase_applied','Applied: '+data.applied+(data.dirty?' · unfinished text kept':''));
        label('phrase_status',data.status+(data.ready?'':'\nUse PREPARE CLEAR WORDS for phrase playback.'));
        var o=object('phrase_play');if(o)o.message('active',data.ready&&!data.dirty?1:0);
    }finally{reflecting--;}
}
function query(){parent('speech_phrase_query');}
function target(v){if(!reflecting)parent('speech_phrase_param','sp_phrase_side',Number(v));}
function gap(v){if(!reflecting)parent('speech_phrase_param','sp_phrase_gap',Number(v));}
function loop(v){if(!reflecting)parent('speech_phrase_param','sp_phrase_loop',Number(v));}
function draft(){
    if(reflecting)return;var a=arrayfromargs(arguments);if(a[0]==='text')a.shift();
    shownText=a.join(' ');parent('speech_phrase_draft',shownText);
}
function draft_key(){
    if(reflecting)return;
    if(keyTask){keyTask.cancel();if(keyTask.freepeer)keyTask.freepeer();}
    keyTask=new Task(function(){var t=keyTask;keyTask=null;if(alive){var o=object('phrase_text');if(o)o.message('bang');}if(t&&t.freepeer)t.freepeer();},host);keyTask.schedule(1);
}
function bank(v){
    var n=Number(v);if(!isFinite(n)||n!==Math.floor(n)||n<0||n>=phraseBanks.length)return;
    insertBank=n;insertWord=0;var o=object('phrase_insert_word');if(!o)return;
    reflecting++;try{o.message('clear');for(var i=0;i<phraseBanks[n].words.length;i++)o.message('append',phraseBanks[n].words[i]);o.message('set',0);}finally{reflecting--;}
}
function word(v){if(!reflecting&&isFinite(Number(v)))insertWord=Math.floor(Number(v));}
function insert(){parent('speech_phrase_insert',insertBank,insertWord);}
function apply(){var o=object('phrase_text');if(o)o.message('bang');parent('speech_phrase_apply');}
function prepare(){parent('speech_phrase_prepare');}
function play(){parent('speech_phrase_play');}
function stop(){parent('speech_phrase_stop');}
function hit(){parent('hit');}
function notifydeleted(){alive=false;if(keyTask){keyTask.cancel();if(keyTask.freepeer)keyTask.freepeer();keyTask=null;}}
