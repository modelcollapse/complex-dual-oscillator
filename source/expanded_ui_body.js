/* Original Max ES5 interface controller. Audio and table processing live elsewhere. */
var host=this;
var parentId=String(jsarguments[1]);
var currentPage=0;
var editorSide=0,editorKind='waves';
var state={};
var tasks=[];
var pendingDialog=null;
var sampleRate=0, sampleRateAt=0, sampleClock=-1;
var recordSide=-1, recordingRate=0, recordCounts=[0,0], stopping=false;
var recordingsStarted=[false,false];
var recordEpochs=[0,0],recordStartEpochs=[0,0];
var pendingRecord=null,recordGeneration=0;
var descriptions=[
 'Classic periodic waves. Shape modulation changes pulse width only for Pulse.',
 'Editable band-limited tables. Linear Position or grid Row / Column selects frames.',
 '32 editable partials. Edit individual ratios, amplitudes, phases and pans on TABLES / BANKS.',
 'Eight editable oscillator voices. The first eight bank rows supply ratios, levels, phases and pans.',
 'Phase remapping: breakpoint, sinusoidal warp, or a resonant window. Separate from cross-PM.',
 'An orbit reads a mathematical surface. Surface, orbit offsets and relative motion shape the sound.',
 'A moving 32-point spring system becomes a waveform. HIT strikes it; audio can excite its motion.',
 '32-band harmonic analysis. Analysis Hz is the source root; played pitch controls resynthesis.',
 'Sixteen recorded-audio grains. FM changes active grain read speed. PM and phase sync do not move grain positions.'
];
function obj(name){try{return host.patcher.getnamed(name);}catch(e){return null;}}
function set(name,value){var o=obj(name);if(o)o.message('set',value);}
function value(name,fallback){var o=obj(name);if(!o)return fallback;var v=o.getvalueof();if(v instanceof Array)v=v[0];return isFinite(Number(v))?Number(v):fallback;}
function status(text){set('mat_status',String(text));}
function material(){var o=obj('materials');if(!o)throw new Error('Material manager missing');return o;}
function mat(){var args=arrayfromargs(arguments);material().message.apply(material(),args);}
function later(fn,ms){var t=new Task(function(){try{fn();}finally{var i=tasks.indexOf(t);if(i>=0)tasks.splice(i,1);if(t.valid!==false&&t.freepeer)t.freepeer();}},host);tasks.push(t);t.schedule(ms);return t;}
function sideIndex(side){return side==='b'||side===1?1:0;}
function sideKey(side){return sideIndex(side)?'b':'a';}
function sendParent(command){outlet(0,command);}
function init(){
 for(var k in expandedSpec.defaults)if(expandedSpec.defaults.hasOwnProperty(k))state[k]=expandedSpec.defaults[k];
 set('mat_import_size',2048);set('mat_import_frames',1);set('mat_brightness',0.5);set('mat_shape',0.5);
 set('mat_capture_length',1000/110);set('record_input_a',0);set('record_input_b',1);
 page(0);
}
function page(index){currentPage=Math.max(0,Math.min(3,Math.round(Number(index)||0)));refresh();}
function editor_context(){
 var side=sideKey(editorSide).toUpperCase();
 if(currentPage===2){
  set('editor_title','SOURCE EDITOR '+side);
  set('editor_context',editorKind==='partials'?'EDITOR '+side+' · PARTIAL / VOICE BANK':'EDITOR '+side+' · WAVETABLE FRAMES');
 }else if(currentPage===3){
  set('editor_title','SOURCE EDITOR '+side);
  set('editor_context','EDITOR '+side+' · AUDIO / SPECTRAL CAPTURE');
 }else{
  set('editor_title','SOURCE EDITORS');
  set('editor_context',currentPage===1?'Expanded interaction · shared by A + B':'Advanced source controls · the main instrument also has A + B controls');
 }
 set('table_heading','WAVETABLE · '+side);
 set('partial_heading','PARTIAL / VOICE BANK · '+side);
 for(var i=0;i<2;i++)set('audio_heading_'+sideKey(i),'AUDIO '+sideKey(i).toUpperCase()+(currentPage===3&&i===editorSide?' · SELECTED':''));
}
function editor_side(side){editorSide=sideIndex(side);editor_context();}
// A navigation command only: choose the material editor and side before the
// parent opens this window. No source, sound parameter or playback changes.
function open_editor(kind,side){
 kind=String(kind);
 if((kind!=='waves'&&kind!=='partials'&&kind!=='audio')||(side!=='a'&&side!=='b'&&side!==0&&side!==1)){
  status('Unknown editor or oscillator side.');return;
 }
 try{
  var selected=sideIndex(side);
  mat('select_side',selected);
  set('mat_side',selected);
  editorSide=selected;editorKind=kind;
  page(kind==='audio'?3:2);
 }catch(e){status('Editor could not be opened: '+e.message);}
}
function refresh(){
 for(var group in pageGroups){
  var show=false;
  if(group.indexOf('page')===0)show=Number(group.substring(4))===currentPage;
  else if(group.indexOf('model_')===0){var bits=group.split('_');show=currentPage===0&&Number(bits[2])===Math.round(state['x_'+bits[1]+'_model']||0);}
  var names=pageGroups[group];for(var i=0;i<names.length;i++){var o=obj(names[i]);if(o)o.hidden=!show;}
 }
 for(var t=0;t<4;t++)set('expanded_tab_'+t,t===currentPage?1:0);
 editor_context();
 for(var s=0;s<2;s++){
  var side=s?'b':'a',m=Math.round(state['x_'+side+'_model']||0);
  var map=expandedSpec.modulation_map[String(m)]||{};
  var linear=Math.round(state['x_'+side+'_navigation']||0)===0;
  active('x_'+side+'_position',linear);
  active('x_'+side+'_row',!linear);active('x_'+side+'_column',!linear);
  active('x_'+side+'_pw',Math.round(state['x_'+side+'_wave']||0)===3);
  active('x_'+side+'_frames',false);
  active('x_'+side+'_pd_resonance',Math.round(state['x_'+side+'_pd_shape']||0)===2);
  var spectralMode=Math.round(state['x_'+side+'_spectral_mode']||0);
  active('x_'+side+'_spectral_scan',spectralMode===2);
  active('x_'+side+'_analysis_hz',spectralMode===0);
  active('x_'+side+'_spectral_time',spectralMode===0);
  var lfo=Number(state['x_'+side+'_lfo_target']||0);
  var destination=lfo===1?map.position:lfo===2?map.column:lfo===3?map.shape:lfo===4?'Fold':lfo===5?'Pan':lfo===6?'Pitch':lfo===7?'Level':'Off';
  var unused=lfo===0||destination==='Unused';
  if(m===0&&lfo===3&&Math.round(state['x_'+side+'_wave']||0)!==3)unused=true;
  if(m===1&&lfo===2&&linear)unused=true;
  if(m===7&&lfo===1&&spectralMode!==2)unused=true;
  active('x_'+side+'_lfo_depth',!unused);
  set('method_note_'+side,descriptions[m]+'\nMotion: '+(unused&&lfo!==0?'inactive in this setting':destination||'Off'));
 }
 var grainA=Math.round(state.x_a_model||0)===8,grainB=Math.round(state.x_b_model||0)===8;
 active('x_pm_ab',!grainB);active('x_pm_ba',!grainA);
 active('x_sync',!grainB);active('x_feedback',!(grainA&&grainB));active('x_reset',!(grainA&&grainB));
 hint('x_pm_ab',grainB?'Inactive: granular B does not map phase modulation to sample position.':'Moves B waveform phase using source A.');
 hint('x_pm_ba',grainA?'Inactive: granular A does not map phase modulation to sample position.':'Moves A waveform phase using source B.');
 hint('x_sync',grainB?'Inactive: granular B does not follow carrier phase sync.':grainA?'A carrier phase synchronizes B. Granular A has no single waveform phase.':'Synchronizes B to A carrier phase.');
 hint('x_reset','Restarts supported carrier phases. A granular note trigger emits a grain independently of this setting.');
}
function hint(name,text){var o=obj(name);if(o)o.message('sendbox','hint',String(text));}
function active(name,on){var o=obj(name);if(o){var bounds=expandedSpec.schema[name];if(bounds&&!bounds[2]&&!expandedSpec.menus.hasOwnProperty(name))o.message('active',on?1:0);o.message('sendbox','ignoreclick',on?0:1);o.message('textcolor',on?0.93:0.45,on?0.95:0.50,on?0.95:0.53,1);}}
function param(key,v){key=String(key);v=Number(v);if(!expandedSpec.schema.hasOwnProperty(key)||!isFinite(v))return;messnamed(parentId+'-expanded-edit',key,v);}
function reflect(key,v){key=String(key);v=Number(v);if(!isFinite(v))return;state[key]=v;if(expandedSpec.schema.hasOwnProperty(key)){set(key,v);if(/^x_[ab]_spectral_store$/.test(key))set('spectrum_slot_'+key.charAt(2),v);if(/_model$|_navigation$|_wave$|_lfo_target$|_pd_shape$|_spectral_mode$/.test(key))refresh();}}
function toggle_play(){sendParent('toggle_play');}
function hit(){sendParent('hit');}
// This handler is also called by the parent PANIC bus. It must never send a
// parent command: companion PANIC calls it locally, then notifies the parent
// once; the parent's return notification is an idempotent one-way cancel.
function cancel_recording(){
 var previousSide=recordSide,pendingSide=pendingRecord?pendingRecord.side:-1;
 var wasRecording=previousSide>=0||pendingSide>=0;
 recordGeneration++;pendingRecord=null;recordSide=-1;stopping=false;
 for(var s=0;s<2;s++){
  var key=sideKey(s),recorder=obj('mat_recorder_'+key),flag=obj('record_flag_'+key);
  if(recorder)recorder.message('int',0);if(flag)flag.message('float',0);
  recordingsStarted[s]=false;
  if(s===previousSide||s===pendingSide)set('record_status_'+key,'Recording canceled');
 }
 if(wasRecording){try{mat('cancel_recording');}catch(e){status(e.message);}}
}
function panic(){cancel_recording();sendParent('panic');}
function apply_draw(){try{var o=obj('mat_points'),v=o.getvalueof();if(!(v instanceof Array)||v.length<2)throw new Error('Draw a cycle first');mat.apply(null,['draw_points'].concat(v));}catch(e){status(e.message);}}
function open_table(){if(pendingDialog)return;pendingDialog={kind:'table',side:sideIndex(value('mat_side',editorSide))};obj('table_dialog').message('bang');}
function table_selected(){if(!pendingDialog||pendingDialog.kind!=='table')return;var path=arrayfromargs(arguments).join(' '),side=pendingDialog.side;pendingDialog=null;mat('select_side',side);set('mat_side',side);editor_side(side);mat('import_table',path);}
function open_source(side){if(pendingDialog)return;pendingDialog={kind:'source',side:sideIndex(side)};obj('source_dialog').message('bang');}
function source_selected(){if(!pendingDialog||pendingDialog.kind!=='source')return;var side=pendingDialog.side;pendingDialog=null;mat('select_side',side);editor_side(side);mat('source_file',arrayfromargs(arguments).join(' '));}
function dialog_cancel(){pendingDialog=null;}
function generate_frame(){mat('generate');}
function generate_bank(){mat('generate_bank');}
function capture_cycle(){mat('capture');}
function capture_spectrum(side){var s=sideIndex(side),k=sideKey(s);if(Math.round(state['x_'+k+'_model']||0)!==7){status('Select Spectral for oscillator '+k.toUpperCase()+' before capturing.');return;}if(!sampleRate||new Date().getTime()-sampleRateAt>250){status('Start audio and let the analysis settle before capturing a spectrum.');return;}mat('capture_spectrum',s,value('spectrum_slot_'+k,0));}
function audio_input(side,index){var o=obj('analysis_selector_'+sideKey(side));if(o)o.message('int',Math.max(1,Math.min(3,Math.round(Number(index))+1)));}
function record_input(side,index){var o=obj('record_selector_'+sideKey(side));if(o)o.message('int',Math.max(1,Math.min(2,Math.round(Number(index))+1)));}
function sample_rate(sr,clock){
 sr=Number(sr);clock=Number(clock);
 if(!isFinite(sr)||sr<8000||sr>384000||!isFinite(clock)||clock<0)return;
 sampleRate=sr;
 if(clock!==sampleClock){sampleClock=clock;sampleRateAt=new Date().getTime();}
 if(recordSide>=0&&Math.abs(sr-recordingRate)>0.1){
  recordGeneration++;pendingRecord=null;mat('cancel_recording');status('Sample rate changed. Recording canceled; previous source retained.');
 }
}
function record_request(side){
 var s=sideIndex(side);
 if(recordSide>=0||pendingRecord){status('Stop the current recording first.');return;}
 var token=++recordGeneration;
 pendingRecord={side:s,token:token,clock:sampleClock};
 var adc=obj('source_input');if(adc)adc.message('start');
 status('Starting audio input for recording…');
 later(function(){try_record(token,0);},60);
}
function try_record(token,attempt){
 if(!pendingRecord||pendingRecord.token!==token||token!==recordGeneration)return;
 if(sampleRate&&sampleRate<=192000&&sampleClock!==pendingRecord.clock&&new Date().getTime()-sampleRateAt<250){
  var s=pendingRecord.side;pendingRecord=null;mat('begin_recording',s,sampleRate);return;
 }
 if(attempt>=5){pendingRecord=null;status(sampleRate>192000?'Recording supports sample rates up to 192 kHz.':'Audio is not running. Choose an audio device in the main window.');return;}
 later(function(){try_record(token,attempt+1);},100);
}
function record_count(side,count,epoch){
 var s=sideIndex(side);count=Number(count);epoch=Number(epoch);if(!isFinite(count)||count<0||!isFinite(epoch)||epoch<0)return;
 recordEpochs[s]=epoch;
 if(recordSide===s&&!stopping){
  if(epoch===recordStartEpochs[s]&&!recordingsStarted[s])return;
  if(count>0)recordingsStarted[s]=true;
  recordCounts[s]=count;
  set('record_status_'+sideKey(s),'Recording '+(count/Math.max(1,recordingRate)).toFixed(2)+' / 10.00 s');
  if(count>=recordingRate*10)record_stop(s);
 }else if(recordSide===s&&stopping&&epoch!==recordStartEpochs[s]){if(count>0)recordingsStarted[s]=true;recordCounts[s]=count;}
}
function record_stop(side){
 var s=sideIndex(side);
 if(pendingRecord&&pendingRecord.side===s){recordGeneration++;pendingRecord=null;set('record_status_'+sideKey(s),'Recording canceled');status('Recording canceled before it began.');return;}
 if(recordSide!==s||stopping)return;
 stopping=true;var k=sideKey(s),token=recordGeneration;
 obj('mat_recorder_'+k).message('int',0);obj('record_flag_'+k).message('float',0);
 later(function(){
  if(token!==recordGeneration||recordSide!==s||!stopping)return;
  var snap=obj('record_snapshot_'+k);if(snap)snap.message('bang');
  var count=recordingsStarted[s]?Math.round(recordCounts[s]):0;
  recordSide=-1;stopping=false;set('record_status_'+k,'Recording stopped');
  mat('recording_done',s,count,sampleRate);
 },65);
}
function updateSourceInfo(){
 try{
  var g=new Global('dualosc_assets_'+parentId);if(g.busy||!g.state)return;
  var d=JSON.parse(g.state);
  for(var s=0;s<2;s++){
   var k=sideKey(s),src=d.sides[s].source;
   set('audio_status_'+k,src.frames?(src.frames/src.sample_rate).toFixed(2)+' seconds · '+Math.round(src.sample_rate)+' Hz · mono source':'No source loaded');
   var player=obj('source_player_'+k);if(player)player.message('startloop');
   var wave=obj('source_wave_'+k);if(wave)wave.message('set',parentId+'-source'+k.toUpperCase());
  }
 }catch(e){status('Source display: '+e.message);}
}
function material_event(kind,v){
 kind=String(kind);
 if(kind==='ready'){
  messnamed(parentId+'-material-ready',Number(v));
  if(Number(v)===1)updateSourceInfo();
 }else if(kind==='record_begin'){
  var s=sideIndex(v),k=sideKey(s);recordSide=s;recordingRate=sampleRate;recordCounts[s]=0;recordingsStarted[s]=false;recordStartEpochs[s]=recordEpochs[s];stopping=false;
  obj('mat_recorder_'+k).message('reset');obj('mat_recorder_'+k).message('int',1);obj('record_flag_'+k).message('float',1);
 }else if(kind==='record_cancel'){
  recordGeneration++;pendingRecord=null;
  var key=sideKey(v);obj('mat_recorder_'+key).message('int',0);obj('record_flag_'+key).message('float',0);recordSide=-1;stopping=false;set('record_status_'+key,'Recording canceled');
 }
}
function notifydeleted(){
 recordGeneration++;pendingRecord=null;
 for(var i=0;i<tasks.length;i++){var t=tasks[i];if(t.valid!==false){t.cancel();if(t.freepeer)t.freepeer();}}
 tasks=[];
 if(recordSide>=0){try{mat('cancel_recording');}catch(e){}}
}
