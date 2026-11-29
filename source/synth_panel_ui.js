/* Read-only overview graphs of accepted bases and actual global phases. */
autowatch=1;inlets=1;outlets=0;
var host=this,parentId=String(jsarguments[1]),values={},phases={},refreshTask=null;
function obj(n){try{return host.patcher.getnamed(n);}catch(e){return null;}}
function context(k,v){k=String(k);v=Number(v);if(!isFinite(v))return;values[k]=v;if(/^c_(attack|decay|sustain|release)$|^mode$|^gm_tempo$|^gm_lfo[1-4]_(rate|wave|sync|division)$/.test(k))refresh();}
function reflect(k,v){context(k,v);}
function meter(id,value,phase){var n={1:1,2:2,5:3,6:4}[Math.round(Number(id))];if(n){phases[n]=Number(phase)||0;drawLfo(n);}}
function drawLfo(n){var q=obj('panel_lfo_curve_'+n),wave=values['gm_lfo'+n+'_wave']||0,rate=values['gm_lfo'+n+'_rate']||0,sync=Number(values['gm_lfo'+n+'_sync']||0),division=panelMotionSpec.divisions[Math.round(values['gm_lfo'+n+'_division']||0)];if(sync&&division)rate=Number(values.gm_tempo||120)/(60*division.beats);if(q)q.message('lfo',wave,phases[n]||0,rate);var label=obj('panel_lfo_label_'+n);if(label)label.message('set','LFO '+n+' · '+rate.toPrecision(3)+' Hz'+(sync?' SYNC':''));}
function refresh(){var q=obj('amplitude_curve');if(q)q.message('envelope',values.c_attack||10,values.c_decay||200,values.c_sustain===undefined?.75:values.c_sustain,values.c_release||300,values.mode||0);for(var n=1;n<=4;n++)drawLfo(n);}
function init(){refresh();messnamed(parentId+'-panel-command','panel_query');}
function focus_target(){}
