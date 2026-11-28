/* UI-only control proxies. The parent owns values; the existing companion owns DSP. */
var host=this;
var parentId=String(jsarguments[1]);
var state={};
var descriptions=[
 'Classic periodic waves. Pulse width is active for the Pulse waveform.',
 'Editable tables. Linear Position or grid Row / Column selects frames.',
 'Additive synthesis from editable ratios, amplitudes, phases and pans.',
 'An ensemble using the first eight entries in the editable partial bank.',
 'Breakpoint, sinusoidal or resonant phase remapping.',
 'An orbit reads a mathematical surface.',
 'A moving 32-point spring system is scanned at the played pitch.',
 'Harmonic analysis at a specified source frequency; played pitch controls resynthesis.',
 'Recorded-audio grains. FM changes read speed. Reverse sync reverses grain travel; reset sync has no sample-position effect.'
];
var editors={
 '1':{kind:'waves',label:'EDIT WAVES',note:'Draw, import or generate a waveform.'},
 '2':{kind:'partials',label:'EDIT PARTIALS',note:'Edit ratios, amplitudes, phases and pan.'},
 '3':{kind:'partials',label:'EDIT VOICES',note:'Uses the first eight partial-bank rows.'},
 '6':{kind:'audio',label:'EXCITATION AUDIO',note:'Load a loop or choose a live input.'},
 '7':{kind:'audio',label:'AUDIO / CAPTURE',note:'Set the analysis source and store spectra.'},
 '8':{kind:'audio',label:'LOAD / RECORD',note:'Load a file or record up to 10 seconds.'}
};
var shortDestinations={
 '0':['Unused','Unused','Pulse width'],
 '1':['Table position','Grid column','Unused'],
 '2':['Partial count','Ratio stretch','Spectral tilt'],
 '3':['Voice count','Stereo spread','Detune'],
 '4':['Unused','Unused','Phase bend'],
 '5':['Orbit X','Orbit radius','Surface detail'],
 '6':['Strike position','Motion speed','Spring tension'],
 '7':['Spectrum frame','Spectral blur','Spectral tilt'],
 '8':['Grain position','Grain stereo','Grain density']
};
function own(o,k){return Object.prototype.hasOwnProperty.call(o,k);}
function obj(name){try{return host.patcher.getnamed(name);}catch(e){return null;}}
function set(name,value){var o=obj(name);if(o)o.message('set',value);}
function hint(name,text){var o=obj(name);if(o)o.message('sendbox','hint',String(text));}
function active(key,on){
 var o=obj('ui_'+key);if(!o)return;
 if(!expandedSpec.schema[key][2]&&!own(expandedSpec.menus,key))o.message('active',on?1:0);
 o.message('sendbox','ignoreclick',on?0:1);
 o.message('textcolor',on?0.93:0.45,on?0.95:0.50,on?0.95:0.53,1);
}
function init(){
 for(var key in expandedSpec.defaults)if(own(expandedSpec.defaults,key)){
  if(!own(state,key))state[key]=expandedSpec.defaults[key];
  set('ui_'+key,state[key]);
 }
 refresh();
 messnamed(parentId+'-expanded-editor-command','context_query');
}
function param(key,value){
 key=String(key);value=Number(value);
 if(!own(expandedSpec.schema,key)||!isFinite(value))return;
 // No optimistic state write: discrete changes become visible after the
 // parent's output duck and accepted-parameter reflection.
 messnamed(parentId+'-expanded-edit',key,value);
}
function reflect(key,value){
 key=String(key);value=Number(value);
 if(!own(expandedSpec.schema,key)||!isFinite(value))return;
 state[key]=value;set('ui_'+key,value);
 if(/_model$|_navigation$|_wave$|_lfo_target$|_pd_shape$|_spectral_mode$/.test(key))refresh();
 else refresh_context();
}
function context_snapshot(text){
 try{var next=JSON.parse(String(text));if(!next||!next.frames||!next.sourceFrames||!next.spectra||!next.audioInput)return;
  expandedRuntime=next;refresh_context();}catch(e){}
}
function refresh_context(){
 for(var i=0;i<2;i++){
  var side=i?'b':'a',info=expandedVoiceContext(state,expandedRuntime,side),motion=motionContext(side);
  var e=editors[String(info.mode)],button=obj('editor_'+side),radial=expandedCenteredRadial(state,side),label=radial?'OFFSET ORBIT':e?e.label:'';
  if(button){button.hidden=!e&&!radial;if(label&&expandedContextCache['editor-label:'+side]!==label){expandedContextCache['editor-label:'+side]=label;button.message('text',label);button.message('texton',label);}}
  expandedContextSet('editor_note_'+side,radial?'Adds X offset 0.25; keeps pitch and playback.':e?e.note:info.mode===0?'Select Pulse to use pulse width.':info.mode===4?'Resonance applies to Resonant window.':'Move the orbit through the surface.');
  expandedContextHint('editor_'+side,radial?'Offsets X to 0.25; keeps playback state.':e?e.note:'');
  expandedContextSet('method_heading_'+side,info.short||'METHOD CONTROLS');
  expandedContextHint('ui_x_'+side+'_model',descriptions[info.mode]+' '+info.short+'. '+info.detail);
  expandedContextHint('method_heading_'+side,info.short+'. '+info.detail);
  for(var key in info.hints)if(own(info.hints,key)&&key!=='lfo_target')expandedContextHint('ui_x_'+side+'_'+key,info.hints[key]);
  expandedContextHint('ui_x_'+side+'_lfo_target','Current route: '+motion.destination+(motion.unused?' (inactive in this setting).':'.')+' '+info.hints.lfo_target);
 }
}
function motionContext(side){
 var mode=Math.round(state['x_'+side+'_model']||0);
 var target=Math.round(state['x_'+side+'_lfo_target']||0);
 var names=shortDestinations[String(mode)]||shortDestinations['0'];
 var destination=target===0?'Off':target<=3?names[target-1]:
                 target===4?'Fold':target===5?'Pan':target===6?expandedPitchName(side):'Level';
 var unused=target===0||destination==='Unused';
 if(mode===0&&target===3&&Math.round(state['x_'+side+'_wave']||0)!==3)unused=true;
 if(mode===1&&target===2&&Math.round(state['x_'+side+'_navigation']||0)===0)unused=true;
 if(mode===1&&target===1&&Math.round(state['x_'+side+'_navigation']||0)===1)destination='Grid row';
 if(mode===7&&target===1&&Math.round(state['x_'+side+'_spectral_mode']||0)!==2)unused=true;
 return {destination:destination,unused:unused,target:target};
}
function refresh(){
 for(var group in modelGroups)if(own(modelGroups,group)){
  var parts=group.split('_'),side=parts[0],mode=Number(parts[1]);
  var shown=mode===Math.round(state['x_'+side+'_model']||0);
  var names=modelGroups[group];for(var i=0;i<names.length;i++){var o=obj(names[i]);if(o)o.hidden=!shown;}
 }
 for(var s=0;s<2;s++){
  var side=s?'b':'a',prefix='x_'+side+'_',mode=Math.round(state[prefix+'model']||0);
  var linear=Math.round(state[prefix+'navigation']||0)===0;
  active(prefix+'position',linear);active(prefix+'row',!linear);active(prefix+'column',!linear);
  active(prefix+'pw',Math.round(state[prefix+'wave']||0)===3);
  active(prefix+'pd_resonance',Math.round(state[prefix+'pd_shape']||0)===2);
  var spectralMode=Math.round(state[prefix+'spectral_mode']||0);
  active(prefix+'spectral_scan',spectralMode===2);
  active(prefix+'analysis_hz',spectralMode===0);active(prefix+'spectral_time',spectralMode===0);
  var motion=motionContext(side);
  active(prefix+'lfo_depth',!motion.unused);
  set('label_'+prefix+'lfo_target','LFO → '+(motion.unused&&motion.target!==0?'inactive':motion.destination));
  hint('source_title_'+side,descriptions[mode]);
 }
 var grainA=Math.round(state.x_a_model||0)===8,grainB=Math.round(state.x_b_model||0)===8;
 active('x_pm_ab',!grainB);active('x_pm_ba',!grainA);
 active('x_sync',true);active('x_feedback',!(grainA&&grainB));active('x_reset',!(grainA&&grainB));
 hint('ui_x_pm_ab',grainB?'Inactive: granular B does not map phase modulation to sample position.':'Moves B waveform phase using source A.');
 hint('ui_x_pm_ba',grainA?'Inactive: granular A does not map phase modulation to sample position.':'Moves A waveform phase using source B.');
 set('label_x_sync',grainB?'Sync · granular reverse':'Sync');
 hint('ui_x_sync',expandedSyncHelp(grainA,grainB));
 hint('ui_x_reset','Restarts supported carrier phases. A granular note trigger emits a grain independently of this setting.');
 refresh_context();
}
function edit(side){
 side=String(side);if(side!=='a'&&side!=='b')return;
 if(expandedCenteredRadial(state,side)){hear_orbit(side);return;}
 var e=editors[String(Math.round(state['x_'+side+'_model']||0))];
 if(e)messnamed(parentId+'-expanded-editor',e.kind,side);
}
function hear_orbit(side){side=String(side);if((side==='a'||side==='b')&&expandedCenteredRadial(state,side))param('x_'+side+'_terrain_x',0.25);}
