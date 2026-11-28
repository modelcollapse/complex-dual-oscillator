/* Shared, read-only descriptions. Builders inline this into both Max UIs. */
var expandedRuntime={sampleRate:0,baseHz:0,frames:[0,0],sourceFrames:[0,0],spectra:[[],[]],audioInput:[0,0],audioRunning:false};
var expandedContextCache={};
function expandedContextSet(name,text){var key='set:'+name;if(expandedContextCache[key]!==text){expandedContextCache[key]=text;set(name,text);}}
function expandedContextHint(name,text){var key='hint:'+name;if(expandedContextCache[key]!==text){expandedContextCache[key]=text;hint(name,text);}}
function expandedNumber(values,key,fallback){var n=Number(values[key]);return isFinite(n)?n:fallback;}
function expandedPitchName(side){return side==='a'?'Pair pitch':'B pitch';}
function expandedSourceName(index){return ['Loaded audio loop','Live input 1','Live input 2'][index]||'Loaded audio loop';}
function expandedCenteredRadial(values,side){var p='x_'+side+'_';return Math.round(expandedNumber(values,p+'model',0))===5&&Math.round(expandedNumber(values,p+'terrain_surface',0))===1&&Math.abs(expandedNumber(values,p+'terrain_x',0))<0.000001&&Math.abs(expandedNumber(values,p+'terrain_y',0))<0.000001&&Math.abs(expandedNumber(values,p+'terrain_ratio',1)-1)<0.000001;}
function expandedSyncHelp(grainA,grainB){
 return grainB?'Granular B: A reverses B reverses grain read speed. A resets B resets only an unused carrier phase; choose Free-running to remove sync.':
  grainA?'A carrier wraps synchronize B; granular A has no single sample phase.':'A carrier wraps reset or reverse B. Source audio levels do not change sync.';
}
function expandedVoiceContext(values,runtime,side){
 var p='x_'+side+'_',i=side==='a'?0:1,m=Math.round(expandedNumber(values,p+'model',0));
 var hints={},short='',detail='',frames=Number(runtime.frames[i])||0,source=Number(runtime.sourceFrames[i])||0;
 var input=Math.round(Number(runtime.audioInput[i])||0),inputName=expandedSourceName(input);
 var rate=Number(runtime.sampleRate)||0,rateText=rate?Math.round(rate)+' Hz'+(runtime.audioRunning?'':' (last observed)'):'sample rate unknown';
 if(m===0){
  short=Math.round(expandedNumber(values,p+'wave',0))===3?'Pulse width active':'Pulse width: Pulse waveform only';
 }else if(m===1){
  var grid=Math.round(expandedNumber(values,p+'navigation',0))!==0;
  short=frames?(grid?frames+'/32 grid cells · later cells repeat the last frame':frames+' frames · Linear scan'):'Checking waveform bank…';
  detail='Grid cells beyond the bank length read its final frame. Editing a thumbnail does not move the audible scan.';
  hints.row=hints.column=short+'. '+detail;
 }else if(m===2){
  short='Odd / even alternates bank rows';
  detail='Odd / even weights odd/even bank-row numbers, including when their frequency ratios are edited.';
  hints.odd_even=detail;
 }else if(m===3){
  var voices=Math.round(expandedNumber(values,p+'voices',4));
  short=voices===1?'Base 1 voice · detune and spread need more voices':voices+' base voices · first eight bank rows';
  detail=voices===1?'Detune and spread offsets are zero with one voice. They become audible when voice count rises, including through modulation.':'Detune and spread distribute the active bank voices.';
  hints.ensemble_detune=hints.ensemble_spread=detail;
 }else if(m===4){
  if(Math.round(expandedNumber(values,p+'pd_shape',0))!==2)short='Resonance: Resonant window only';
  else{
   var aPitch=expandedNumber(values,'x_a_semitones',0)+expandedNumber(values,'x_a_cents',0)*.01;
   var hz=Number(runtime.baseHz)||0;
   if(hz>0)hz*=Math.pow(2,aPitch/12);
   if(side==='b')hz*=expandedNumber(values,'x_ratio',1)*Math.pow(2,(expandedNumber(values,p+'semitones',0)+expandedNumber(values,p+'cents',0)*.01)/12);
   var requested=expandedNumber(values,p+'pd_resonance',1);
   if(rate&&hz){
    var ceiling=Math.max(1,rate*.4/Math.abs(hz));
    short='Base-pitch resonance '+Math.min(requested,ceiling).toFixed(2)+' · '+rateText;
   }else short='Pitch-dependent resonance ceiling · '+rateText;
   detail='Antialias ceiling = max(1, 0.40 × sample rate / |carrier Hz|). The readout uses base pitch; FM, pitch modulation and global routes can lower the live ceiling.';
  }
  hints.pd_resonance=short+'. '+(detail||'Select Resonant window to use resonance.');
 }else if(m===5){
  short=expandedCenteredRadial(values,side)?'Centered radial base can be silent · OFFSET ORBIT adds X offset':'Orbit speed follows pitch; Y / X sets relative motion';
  detail='Radial ripples at X=Y=0 and Y/X=1 traces a fixed radius and can produce only DC. Add X/Y offset or change Y/X to hear motion; modulation can also move the orbit. OFFSET ORBIT sets only this source’s X offset to 0.25 and keeps playback state.';
  hints.terrain_surface=hints.terrain_x=hints.terrain_y=hints.terrain_ratio=detail;
 }else if(m===6){
  var strike=expandedNumber(values,p+'scan_excite',0),excite=expandedNumber(values,p+'scan_input',0);
  short=excite>0?(input===0&&!source?'No excitation audio loaded'+(strike>0?' · use HIT':' · LOAD AUDIO'):'Excitation: '+inputName):strike>0?'HIT strikes the spring system':'No excitation · raise Strike energy or Audio excitation';
  detail='Strike energy and position shape new HIT strikes. Audio excitation needs a nonzero amount and an audio signal from '+inputName+'.';
  hints.scan_input=detail;hints.scan_strike='Sets the next strike and the location where audio excites the system.';
 }else if(m===7){
  var mode=Math.round(expandedNumber(values,p+'spectral_mode',0));
  var root=expandedNumber(values,p+'analysis_hz',110),requestedMs=expandedNumber(values,p+'spectral_time',80);
  var effectiveMs=Math.max(requestedMs,2000/root);
  hints.spectral_time='Base response '+effectiveMs.toFixed(1)+' ms. The detector needs at least two analysis cycles (2000 / Analysis Hz ms); modulation may change this. Requested '+requestedMs.toFixed(1)+' ms.';
  if(mode===0)short=input===0&&!source?'No analysis audio loaded':inputName+' · base response '+effectiveMs.toFixed(1)+' ms';
  else if(mode===1)short='Held analysis · return to Live to refresh';
  else{
   var frame=Math.max(0,Math.min(15,expandedNumber(values,p+'spectral_scan',0))),lo=Math.floor(frame),hi=Math.min(15,lo+1);
   var slots=runtime.spectra[i]||[],known=slots.length===16;
   var present=known&&(slots[lo]||(frame>lo&&slots[hi]));
   short='Base stored frame '+frame.toFixed(1)+(known?(present?' · ready':' · empty / silent'):' · checking slots');
  }
  detail='Capture stores the last Live/Held analysis, not the currently selected stored frame. Match Analysis Hz to the source root; empty stored slots are silent.';
  hints.spectral_scan=short+'. '+detail;hints.spectral_store=detail;
 }else if(m===8){
  var ms=expandedNumber(values,p+'grain_ms',120),density=expandedNumber(values,p+'grain_density',12);
  var maximum=Math.min(100,15500/Math.max(5,ms)),effective=Math.min(density,maximum);
  short=source?'Base '+effective.toFixed(1)+' grains/s · pool max '+maximum.toFixed(1)+'/s':'No grain source loaded · LOAD / RECORD';
  detail='Sixteen-grain pool: density is capped at min(100, 15.5 / grain duration in seconds). Base density shown before modulation. Grain position, length, scatter and stereo changes apply to new grains.';
  hints.grain_density=effective.toFixed(1)+' grains/s at base settings; pool ceiling '+maximum.toFixed(1)+'/s. '+detail;
  hints.grain_ms=detail;
  hints.grain_position='Start position in the loaded / recorded buffer. Position 1 wraps to the start; this is separate from the Analysis / excitation source selector.';
 }
 hints.semitones=side==='a'?'Transposes the entire A/B pair in semitones.':'B interval relative to A multiplied by the B/A ratio.';
 hints.cents=side==='a'?'Fine tuning of the entire A/B pair in cents.':'Additional B-only fine tuning in cents.';
 hints.pan=m===2||m===3||m===8?'Balances this source’s stereo left/right channels; a hard side attenuates the opposite channel.':'Equal-power pan for this source.';
 hints.lfo_target='Pitch destination: '+expandedPitchName(side)+'. Each source has one local sine LFO; global motion provides additional routes.';
 return {short:short,detail:detail,hints:hints,mode:m};
}
