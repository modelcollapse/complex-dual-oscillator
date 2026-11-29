/* Native-only acceptance cases, concatenated after native_sequencer_suite.js.
 * The common runner owns case boundaries and all asynchronous deadlines.
 * Widget messages exercise the real native graph; no physical mouse claim.
 */
function sequenceUiScalar(object){var v=object.getvalueof();return Number(v instanceof Array?v[0]:v);}
function sequenceUiList(object){var v=object.getvalueof();return v instanceof Array?v.slice():[v];}
function sequenceUiEqual(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function sequenceUiWriteFile(path,data){var f=new File(path,'write','TEXT');if(!f.isopen)throw Error('Cannot write private native UI checkpoint');try{f.eof=0;controller.writePresetText(f,JSON.stringify(data));}finally{f.close();}}
function sequenceUiMismatches(actual,expected,keys){var out=[];for(var i=0;i<keys.length;i++){var k=keys[i];if(actual[k]!==expected[k])out.push(k);}return out;}
function sequenceUiNativeMismatches(actual,expected,keys,service){var out=[];for(var i=0;i<keys.length;i++){var k=keys[i];if(!service.parameterRestored(controller,k,actual[k],expected[k]))out.push(k);}return out;}
function sequenceUiCleanMaterial(value){if(!value)return value;var result=clone(value);for(var i=0;i<result.sides.length;i++)if(result.sides[i].source)result.sides[i].source.path='';return result;}
function sequenceUiMaterialEqual(a,b){return sequenceUiEqual(sequenceUiCleanMaterial(a),sequenceUiCleanMaterial(b));}

function nativeSequencePersistence(done){
 var v=baseline(2);v.x_a_model=1;v.x_b_model=1;v.x_a_position=.25;v.seq_length=7;v.seq_tempo=137;v.seq_swing=.375;v.seq_transpose=-7;v.seq_direction=1;
 v.seq_step16_pitch=71;v.seq_step16_velocity=117;v.seq_step16_gate=.375;v.seq_step16_state=2;
 v.seq_lane1_target=target('x_a_position');v.seq_lane1_amount=.25;v.seq_lane2_target=target('x_b_pan');v.seq_lane2_amount=-.375;
 for(var step=1;step<=16;step++){v['seq_lane1_step'+step]=(step-8)/16;v['seq_lane2_step'+step]=(9-step)/16;}
 apply(v,function(){
  controller.capture_scene(0);var sceneA=clone(controller.sceneA);
  controller.panel_edit('seq_step16_pitch',74);controller.panel_edit('seq_lane2_amount',.5);controller.panel_edit('x_a_position',.625);
  idle(function(){
   controller.capture_scene(1);var sceneB=clone(controller.sceneB),saved=controller.capture(),document=JSON.parse(controller.workspace_document()),filename=folder+'sequence-persistence.json',token=controller.save_snapshot_to(filename,JSON.stringify(document));
   if(!token)throw Error('Native save worker did not accept the persistence request');
   wait(function(){return controller.saveBundleJobs[token]&&controller.saveBundleJobs[token].status!=='pending';},function(){
    var job=controller.saveBundleJobs[token],file=job.status==='saved'?JSON.parse(readText(filename)):null,decoded=file?controller.decodePreset(clone(file),filename):null;
    var keys=Object.keys(controller.schema),roundTrip=!!decoded&&sequenceUiEqual(decoded.values,saved)&&sequenceUiEqual(decoded.scenes.a,sceneA)&&sequenceUiEqual(decoded.scenes.b,sceneB);
    var materialRoundTrip=!!decoded&&sequenceUiMaterialEqual(decoded.materials,document.materials)&&sequenceUiMaterialEqual(decoded.scenes.ma,document.scene_materials_a)&&sequenceUiMaterialEqual(decoded.scenes.mb,document.scene_materials_b);
    check('Native save worker preserves all432 values, distinct scenes and complete materials',job.status==='saved'&&file&&file.format==='dual-oscillator/9'&&file.version==='0.12.0'&&keys.length===432&&roundTrip&&materialRoundTrip&&!sequenceUiEqual(sceneA,sceneB),{save_status:job.status,error:job.error||'',format:file&&file.format,parameter_count:keys.length,scene_a_equal:!!decoded&&sequenceUiEqual(decoded.scenes.a,sceneA),scene_b_equal:!!decoded&&sequenceUiEqual(decoded.scenes.b,sceneB),scenes_distinct:!sequenceUiEqual(sceneA,sceneB),current_values_equal:!!decoded&&sequenceUiEqual(decoded.values,saved),complete_materials_equal:materialRoundTrip});
    if(!file||!decoded)throw Error('Native persistence file could not be decoded after the save-worker check');
    var oldKeys=controller.v8Parameters||[],newKeys=keys.filter(function(k){return oldKeys.indexOf(k)<0;}),legacy=clone(file),sections=['parameters','scene_a','scene_b'];legacy.format='dual-oscillator/8';legacy.version='0.11.0';
    for(var section=0;section<sections.length;section++){var original=legacy[sections[section]],projected={};for(var i=0;i<oldKeys.length;i++)projected[oldKeys[i]]=original[oldKeys[i]];legacy[sections[section]]=projected;}
    var legacyDecoded=controller.decodePreset(clone(legacy),filename),oldErrors=[],defaultErrors=[];
    var expectedSections=[legacy.parameters,legacy.scene_a,legacy.scene_b],actualSections=[legacyDecoded.values,legacyDecoded.scenes.a,legacyDecoded.scenes.b];
    for(section=0;section<3;section++)for(i=0;i<oldKeys.length;i++){var key=oldKeys[i];if(actualSections[section][key]!==expectedSections[section][key])oldErrors.push(sections[section]+':'+key);}
    for(section=0;section<3;section++)for(i=0;i<newKeys.length;i++){key=newKeys[i];if(actualSections[section][key]!==controller.base[key])defaultErrors.push(sections[section]+':'+key);}
    var oldMaterials=sequenceUiMaterialEqual(legacyDecoded.materials,decoded.materials)&&sequenceUiMaterialEqual(legacyDecoded.scenes.ma,decoded.scenes.ma)&&sequenceUiMaterialEqual(legacyDecoded.scenes.mb,decoded.scenes.mb);
    check('Native format8 migration preserves978 original fields, both scenes and materials',oldKeys.length===326&&oldErrors.length===0&&oldMaterials,{old_values_checked:oldKeys.length*3,old_mismatches:oldErrors,scene_count:2,complete_materials_equal:oldMaterials});
    var neutral=legacyDecoded.values.seq_enabled===0&&legacyDecoded.values.seq_lane1_target===0&&legacyDecoded.values.seq_lane2_target===0&&legacyDecoded.values.seq_lane1_amount===0&&legacyDecoded.values.seq_lane2_amount===0;
    check('Native migration adds318 exact sequencer defaults with disabled playback and lanes',newKeys.length===106&&defaultErrors.length===0&&neutral,{new_defaults_checked:newKeys.length*3,new_parameter_count:newKeys.length,default_mismatches:defaultErrors,seq_enabled:legacyDecoded.values.seq_enabled,lane_targets:[legacyDecoded.values.seq_lane1_target,legacyDecoded.values.seq_lane2_target],lane_amounts:[legacyDecoded.values.seq_lane1_amount,legacyDecoded.values.seq_lane2_amount]});
    legacy.workspace={format:'dual-oscillator-workspace/1',version:'0.11.0',drafts:JSON.parse(manager.draft_snapshot()),selection:{side:0,frame:0,partial:0,editorPage:2,editorKind:'waves',parentPage:3,master:-18,view:5,sceneMorph:.25},speechPhrase:null};
    var legacyPath=folder+'sequence-legacy-workspace.json';sequenceUiWriteFile(legacyPath,legacy);
    var recovery=p.getnamed('workspace_recovery').js,candidate=recovery.readCheckpoint(legacyPath),selection=clone(candidate.extra.selection);
    controller.panel_view(1);send(p.getnamed('view'),'int',0);recovery.beginRecovery(candidate);
    wait(function(){return !recovery.recovering;},function(){
     var mismatches=sequenceUiNativeMismatches(controller.capture(),candidate.expected.values,keys,recovery),sceneExact=sequenceUiEqual(controller.sceneA,candidate.expected.scenes.a)&&sequenceUiEqual(controller.sceneB,candidate.expected.scenes.b),materialExact=sequenceUiMaterialEqual(JSON.parse(manager.snapshot()),candidate.expected.materials);
     var restored=String(recovery.lastStatus).indexOf('Workspace recovered')===0&&controller.panelView===0&&value('view')===5&&value('play')===0&&!snapshot().running&&mismatches.length===0&&sceneExact&&materialExact;
     check('Actual legacy workspace recovery defaults Panel independently and retains scope view5',!Object.prototype.hasOwnProperty.call(selection,'panelView')&&selection.view===5&&restored,{read_method:'actual workspace_recovery.readCheckpoint / File',restore_method:'actual beginRecovery / load_from / finishRecovery',scope_view:value('view'),panel_view:controller.panelView,missing_panel_view_defaults_to:0,play:value('play'),running:snapshot().running,recovery_status:String(recovery.lastStatus),current_mismatches:mismatches,scene_numeric_exact:sceneExact,material_exact:materialExact});
     done({save_status:job.status,parameter_count:keys.length,old_fields_checked:oldKeys.length*3,new_defaults_checked:newKeys.length*3,legacy_scope_view:value('view'),legacy_panel_view:controller.panelView});
    },'Actual legacy workspace restore');
   },'Native432 parameter save worker');
  });
 });
}

function nativeSequenceGateRoundtrip(done){
 var before=controller.capture(),recovery=p.getnamed('workspace_recovery').js,expected=[],original=[],originalStates=[],objects=[],states=[],classes=[],formats=[];
 for(var i=1;i<=16;i++){var o=sequencePatch.getnamed('ui_seq_step'+i+'_gate'),format=o.getattr('format');objects.push(o);states.push(sequencePatch.getnamed('ui_seq_step'+i+'_state'));classes.push(String(o.maxclass));formats.push(Number(format instanceof Array?format[0]:format));expected.push(i%2?.375:.625);original.push(before['seq_step'+i+'_gate']);originalStates.push(before['seq_step'+i+'_state']);send(states[i-1],'int',1);}
 wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_state')!==1)return false;return true;},function(){
  controller.sequencer_query();var noteStates=[];for(var i=1;i<=16;i++){noteStates.push(value('seq_step'+i+'_state'));send(objects[i-1],'float',expected[i-1]);}
  wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_gate')!==expected[i-1]||sequenceUiScalar(objects[i-1])!==expected[i-1])return false;return true;},function(){
   var accepted=[],actual=[];for(var i=1;i<=16;i++){accepted.push(value('seq_step'+i+'_gate'));actual.push(sequenceUiScalar(objects[i-1]));send(objects[i-1],'float',original[i-1]);}
   wait(function(){for(var i=1;i<=16;i++)if(!recovery.parameterRestored(controller,'seq_step'+i+'_gate',value('seq_step'+i+'_gate'),original[i-1])||!recovery.parameterRestored(controller,'seq_step'+i+'_gate',sequenceUiScalar(objects[i-1]),original[i-1]))return false;return true;},function(){
    for(var i=1;i<=16;i++)send(states[i-1],'int',originalStates[i-1]);
    wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_state')!==originalStates[i-1])return false;return true;},function(){
     var restored=controller.capture(),restoredAccepted=[],restoredActual=[],restoredStates=[];for(var i=1;i<=16;i++){restoredAccepted.push(restored['seq_step'+i+'_gate']);restoredActual.push(sequenceUiScalar(objects[i-1]));restoredStates.push(restored['seq_step'+i+'_state']);}
     var mismatch=sequenceUiNativeMismatches(restored,before,Object.keys(controller.schema),recovery);
     done({values_checked:16,expected:expected,accepted:accepted,actual:actual,native_classes:classes,native_formats:formats,note_states_before:originalStates,note_states_during:noteStates,restore_states:restoredStates,restore_expected:original,restore_accepted:restoredAccepted,restore_actual:restoredActual,restore_mismatches:mismatch,all432_restored:mismatch.length===0});
    },'All16 Gate step states restore');
   },'All16 fractional Gate values restore');
  },'All16 fractional Gate widget callbacks');
 },'All16 Gate steps accept Note state');
}

function nativeSequenceWindow(done){
 var before=windowState(),started=now();send(p.getnamed('sequence_button'),'bang');
 wait(function(){return windowState().visible===true;},function(){
  var after=windowState(),open={requested_via:'actual main sequence_button -> production open/pcontrol',before_visible:before.visible,after_visible:after.visible,title:after.title,error:after.error,elapsed_ms:now()-started};report.sequence_window_open=open;
  check('Actual Sequence Editor opens through its native launcher and connected pcontrol',before.visible===false&&after.visible===true&&!after.error&&!!after.title,open);
  var missing=[],hidden=[],wrong=[];
  for(var n=1;n<=16;n++)for(var i=0;i<4;i++){var suffix=['pitch','velocity','gate','state'][i],name='ui_seq_step'+n+'_'+suffix;try{var object=sequencePatch.getnamed(name);if(!object)missing.push(name);else{if(object.hidden===true||object.hidden===1)hidden.push(name);var expected=suffix==='velocity'?'slider':suffix==='state'?'umenu':'number',nativeClass=String(object.maxclass),gateFamily=suffix==='gate'&&(nativeClass==='number'||nativeClass==='flonum');if(nativeClass!==expected&&!gateFamily)wrong.push({name:name,expected:expected,actual:String(object.maxclass)});}}catch(error){missing.push(name);}}
  for(n=1;n<=2;n++)try{object=sequencePatch.getnamed('sequence_lane_values_'+n);if(!object)missing.push('lane'+n);else if(String(object.maxclass)!=='multislider')wrong.push({name:'lane'+n,actual:String(object.maxclass)});}catch(ignored){missing.push('lane'+n);}
  nativeSequenceGateRoundtrip(function(gates){var fractions=gates.values_checked===16&&gates.expected.every(function(x,i){return x===gates.accepted[i]&&x===gates.actual[i];})&&gates.native_formats.every(function(f){return f===6;})&&gates.all432_restored&&gates.restore_mismatches.length===0;
   check('All sixteen native step fields and two modulation-lane editors are loaded and visible',missing.length===0&&hidden.length===0&&wrong.length===0&&fractions,{steps:16,step_fields:64,lane_editors:2,missing:missing,hidden:hidden,wrong_classes:wrong,fractional_gate_roundtrip:gates});
   done({window_open:open,missing_controls:missing,hidden_controls:hidden,wrong_classes:wrong,fractional_gate_values_checked:gates.values_checked,all432_restored:gates.all432_restored});
  });
 },'Actual Sequence Editor native window');
}

function nativePerformReadoutRemap(done){
 var original=controller.capture(),originalView=controller.panelView,performPatch=p.getnamed('synth_perform').subpatcher(),performUI=performPatch.getnamed('synth_perform_ui').js,recovery=p.getnamed('workspace_recovery').js;
 var stages=[{name:'initial-wavetable',engine:2},{name:'coupled',button:'tab_core',engine:0},{name:'coupled-pulse',models:3,engine:0},{name:'plaits',button:'tab_plaits',engine:1},{name:'speech',models:7,engine:1},{name:'expanded-return',button:'tab_expanded',engine:2},{name:'additive-positive-minimum',models:2,engine:2},{name:'spectral-positive-minimum',models:7,engine:2},{name:'granular-positive-minimum',models:8,engine:2},{name:'classic-unused-fields',models:0,engine:2},{name:'wavetable-zero-row-column',models:1,engine:2}],evidence=[],mismatches=[],fieldsChecked=0;
 function observe(stage){var values=controller.capture(),rows=[],errors=[];
  for(var groupIndex=0;groupIndex<3;groupIndex++){var group=['a','b','mix'][groupIndex],count=group==='mix'?4:6;
   for(var i=0;i<count;i++){var name='perform_'+group+'_'+i+'_value',key=performUI.maps[group][i],expected=key?values[key]:0,actual=sequenceUiScalar(performPatch.getnamed(name)),equal=key?recovery.parameterRestored(controller,key,actual,expected):actual===0;fieldsChecked++;rows.push({widget:name,key:key||null,expected:expected,actual:actual,matched:equal});if(!equal)errors.push({widget:name,key:key||null,expected:expected,actual:actual});}}
  var aKey=performUI.modelKey('a'),bKey=performUI.modelKey('b'),a=sequenceUiScalar(performPatch.getnamed('perform_model_a')),b=sequenceUiScalar(performPatch.getnamed('perform_model_b')),modelsMatch=a===values[aKey]&&b===values[bKey],engineMatch=performUI.engine()===values.engine&&values.engine===stage.engine;
  if(!modelsMatch)errors.push({model_menus:[a,b],expected_models:[values[aKey],values[bKey]]});if(!engineMatch)errors.push({engine:values.engine,ui_engine:performUI.engine(),expected_engine:stage.engine});
  evidence.push({stage:stage.name,engine:values.engine,model_keys:[aKey,bKey],models:[a,b],model_menus_match:modelsMatch,fields_checked:rows.length,readouts:rows,mismatches:errors});for(var j=0;j<errors.length;j++)mismatches.push({stage:stage.name,error:errors[j]});
 }
 function step(index){if(index>=stages.length){apply(original,function(){observe({name:'restored-original',engine:original.engine});var restored=sequenceUiNativeMismatches(controller.capture(),original,Object.keys(controller.schema),recovery);send(p.getnamed(originalView?'perform_view_button':'panel_view_button'),'bang');done({stages:evidence.length,fields_checked:fieldsChecked,expected_fields:192,mismatches:mismatches,restore_mismatches:restored,evidence:evidence});});return;}
  var stage=stages[index];if(stage.button)send(p.getnamed(stage.button),'bang');if(stage.models!==undefined){send(performPatch.getnamed('perform_model_a'),'int',stage.models);send(performPatch.getnamed('perform_model_b'),'int',stage.models);}
  idle(function(){later(function(){observe(stage);step(index+1);},40);});
 }
 send(p.getnamed('perform_view_button'),'bang');step(0);
}

/* Attribute observations use supported native Maxobj readers. No attribute is
 * assigned here: all context changes enter through production widget callbacks. */
function nativeSequenceAudibility(done){
 var original=controller.capture(),originalView=controller.panelView,originalPage=controller.currentPage,recovery=p.getnamed('workspace_recovery').js;
 var performPatch=p.getnamed('synth_perform').subpatcher(),performUI=performPatch.getnamed('synth_perform_ui').js,keys=['seq_enabled','seq_lane1_target','seq_lane1_amount','seq_lane2_target','seq_lane2_amount'];
 var families=[{name:'chord-aux',model:6,lane:1,key:'a_aux',amount:-.5},{name:'speech-harmonics',model:7,lane:2,key:'a_harmonics',amount:.5},{name:'warps-algorithm',model:0,lane:1,key:'algorithm',amount:.5},{name:'warps-wet',model:0,lane:2,key:'wet',amount:-.5}],stages=['baseline','armed','target-off','zero','disabled','rearmed'],evidence=[],mismatches=[],fieldsChecked=0;
 function scalar(v){return Number(v instanceof Array?v[0]:v);}
 function observe(family,stage,expectedActive,observed){
  var values=controller.capture(),context={},reflected={},rows=[],errors=[],panelVisible=false,performVisible=false,zero=true;
  for(var i=0;i<keys.length;i++){context[keys[i]]=values[keys[i]];reflected[keys[i]]=performUI.state[keys[i]];if(context[keys[i]]!==reflected[keys[i]])errors.push({kind:'context',key:keys[i],expected:context[keys[i]],actual:reflected[keys[i]]});}
  for(var lane=1;lane<=2;lane++)for(var step=1;step<=16;step++)if(values['seq_lane'+lane+'_step'+step]!==0)zero=false;
  function read(surface,widget,attribute,expected){var object=(surface==='Panel'?p:performPatch).getnamed(widget),actual=attribute==='ignoreclick'?scalar(object.ignoreclick):attribute==='hint'?String(object.getboxattr('hint')):scalar(object.getattr(attribute)),hidden=scalar(object.hidden),matched=actual===expected&&hidden===0;fieldsChecked++;rows.push({surface:surface,widget:widget,attribute:attribute,expected:expected,actual:actual,hidden:hidden,matched:matched});if(!matched)errors.push({surface:surface,widget:widget,attribute:attribute,expected:expected,actual:actual,hidden:hidden});}
  send(p.getnamed('panel_view_button'),'bang');wait(function(){return controller.panelView===0;},function(){panelVisible=controller.panelView===0&&(p.getnamed('synth_perform').hidden===true||p.getnamed('synth_perform').hidden===1);
  if(family.name==='chord-aux')read('Panel','a_harmonics','active',expectedActive?1:0);
  if(family.name==='speech-harmonics'){read('Panel','a_timbre','active',expectedActive?1:0);read('Panel','a_morph','active',expectedActive?1:0);}
  if(family.name==='warps-algorithm'){read('Panel','warps_freeze','ignoreclick',expectedActive?0:1);read('Panel','warps_pre_gain','ignoreclick',expectedActive?0:1);}
  if(family.name==='warps-wet'){read('Panel','balance','hint',expectedActive?'Balances A/B in the dry mix only.':'Dry balance is inaudible at Processed=1; retained for the dry mix.');read('Panel','width','hint',expectedActive?'Stereo width of the dry mix only; Warps processing is mono.':'Dry width is inaudible at Processed=1; retained for the dry mix.');}
  send(p.getnamed('perform_view_button'),'bang');wait(function(){return controller.panelView===1;},function(){performVisible=controller.panelView===1&&p.getnamed('synth_perform').hidden!==true&&p.getnamed('synth_perform').hidden!==1;
  function performControl(index,active){var name='perform_'+(family.name==='chord-aux'||family.name==='speech-harmonics'?'a':'mix')+'_'+index;read('Perform',name,'active',active?1:0);read('Perform',name,'ignoreclick',active?0:1);read('Perform',name+'_value','cantchange',active?0:1);read('Perform',name+'_value','ignoreclick',active?0:1);}
  if(family.name==='chord-aux')performControl(0,expectedActive);
  if(family.name==='speech-harmonics'){performControl(1,expectedActive);performControl(2,expectedActive);}
  if(family.name==='warps-algorithm')performControl(0,true);
  if(family.name==='warps-wet')performControl(3,true);
  if(!panelVisible||!performVisible)errors.push({kind:'view',panel_visible:panelVisible,perform_visible:performVisible});
  if(!zero||snapshot().running||value('play')!==0||values.gm_bypass!==1)errors.push({kind:'probe_state',zero:zero,running:snapshot().running,play:value('play'),gm_bypass:values.gm_bypass});
  evidence.push({family:family.name,stage:stage,lane:family.lane,target_key:family.key,expected_active:expectedActive,engine:values.engine,a_model:values.a_model,a_aux:values.a_aux,a_harmonics:values.a_harmonics,a_depth:values.a_depth,algorithm:values.algorithm,wet:values.wet,gm_bypass:values.gm_bypass,context:context,perform_context:reflected,lane_values_zero:zero,running:snapshot().running,play:value('play'),panel_visible:panelVisible,perform_visible:performVisible,readouts:rows,mismatches:errors});
  for(i=0;i<errors.length;i++)mismatches.push({family:family.name,stage:stage,error:errors[i]});
  observed();},'Native audibility Perform view');},'Native audibility Panel view');
 }
 function stage(family,index){if(index>=stages.length){nextFamily(families.indexOf(family)+1);return;}var enabled=index===4?0:1,destination=index===0||index===2?0:target(family.key),amount=index===0||index===3?0:family.amount,expectedActive=index===1||index===5;
  send(sequencePatch.getnamed('ui_seq_enabled'),'int',enabled);send(sequencePatch.getnamed('ui_seq_lane'+family.lane+'_target'),'int',destination);send(sequencePatch.getnamed('ui_seq_lane'+family.lane+'_amount'),'float',amount);
  wait(function(){return value('seq_enabled')===enabled&&value('seq_lane'+family.lane+'_target')===destination&&value('seq_lane'+family.lane+'_amount')===amount;},function(){later(function(){observe(family,stages[index],expectedActive,function(){stage(family,index+1);});},60);},'Native audibility context accepts '+family.name+'/'+stages[index]);
 }
 function nextFamily(index){if(index>=families.length){apply(original,function(){send(p.getnamed(['tab_core','tab_motion','tab_plaits','tab_expanded'][originalPage]),'bang');send(p.getnamed(originalView?'perform_view_button':'panel_view_button'),'bang');wait(function(){return controller.currentPage===originalPage&&controller.panelView===originalView;},function(){var restore=sequenceUiNativeMismatches(controller.capture(),original,Object.keys(controller.schema),recovery);done({stages:evidence.length,fields_checked:fieldsChecked,mismatches:mismatches,evidence:evidence,restore_mismatches:restore,all432_restored:restore.length===0,view_restored:true});},'Audibility probe restores original native tabs');});return;}
  var family=families[index],v=baseline(1);v.a_model=family.model;v.a_aux=1;v.a_harmonics=0;v.a_depth=0;v.algorithm=0;v.wet=1;v.gm_bypass=1;apply(v,function(){send(p.getnamed('tab_plaits'),'bang');stage(family,0);});
 }
 nextFamily(0);
}

function nativeSequenceInboundLanes(done){
 var v=baseline(2),initial=[[],[]],updated=[[],[]],proof={stages:2,values_checked:64,evidence:[],mismatches:[]};v.x_a_model=1;v.x_b_model=1;
 for(var step=1;step<=16;step++){initial[0].push((step-8)/16);initial[1].push([-.75,-.25,.25,.75][(step-1)%4]);updated[0].push((9-step)/16);updated[1].push([.625,-.625,.375,-.375][(step-1)%4]);for(var index=0;index<2;index++)v['seq_lane'+(index+1)+'_step'+step]=initial[index][step-1];}
 function observe(stage,expected){var values=controller.capture(),accepted=[[],[]],actual=[],errors=[];
  for(var lane=1;lane<=2;lane++){actual.push(sequenceUiList(sequencePatch.getnamed('sequence_lane_values_'+lane)));for(var i=1;i<=16;i++){var acceptedValue=values['seq_lane'+lane+'_step'+i];accepted[lane-1].push(acceptedValue);if(acceptedValue!==expected[lane-1][i-1])errors.push({kind:'canonical',lane:lane,step:i,expected:expected[lane-1][i-1],actual:acceptedValue});if(actual[lane-1][i-1]!==acceptedValue)errors.push({kind:'widget',lane:lane,step:i,expected:acceptedValue,actual:actual[lane-1][i-1]});}if(actual[lane-1].length!==16)errors.push({kind:'widget_length',lane:lane,expected:16,actual:actual[lane-1].length});}
  proof.evidence.push({stage:stage,expected:clone(expected),accepted:accepted,actual:actual,values_checked:32,mismatches:errors});for(var j=0;j<errors.length;j++)proof.mismatches.push({stage:stage,error:errors[j]});
 }
 apply(v,function(){observe('initial',initial);for(var lane=1;lane<=2;lane++)for(var i=1;i<=16;i++)controller.sequencer_edit('seq_lane'+lane+'_step'+i,updated[lane-1][i-1]);later(function(){observe('updated',updated);done(proof);},40);});
}

function nativeSequenceVelocityBounds(done){
 var before=controller.capture(),original=[],originalStates=[],objects=[],states=[],offsets=[],sizes=[],classes=[],noteStates=[];
 var requests=[1,111,127,0],expectedStages=[1,111,127,1],requested=[],expected=[],accepted=[],actual=[],mismatches=[],zeroBaselineAccepted=[],zeroBaselineActual=[];
 function attribute(o,key){var v=o.getattr(key);return Number(v instanceof Array?v[0]:v);}
 for(var i=1;i<=16;i++){var o=sequencePatch.getnamed('ui_seq_step'+i+'_velocity');objects.push(o);states.push(sequencePatch.getnamed('ui_seq_step'+i+'_state'));original.push(before['seq_step'+i+'_velocity']);originalStates.push(before['seq_step'+i+'_state']);offsets.push(attribute(o,'min'));sizes.push(attribute(o,'size'));classes.push(String(o.maxclass));send(states[i-1],'int',1);}
 function stage(index){
  if(index>=requests.length){
   for(var i=1;i<=16;i++)send(objects[i-1],'int',original[i-1]);
   wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_velocity')!==original[i-1]||sequenceUiScalar(objects[i-1])!==original[i-1])return false;return true;},function(){
    for(var i=1;i<=16;i++)send(states[i-1],'int',originalStates[i-1]);
    wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_state')!==originalStates[i-1]||sequenceUiScalar(states[i-1])!==originalStates[i-1])return false;return true;},function(){
     var restored=controller.capture(),restoreAccepted=[],restoreActual=[],restoreStates=[],restoreStateActual=[];
     for(var i=1;i<=16;i++){restoreAccepted.push(restored['seq_step'+i+'_velocity']);restoreActual.push(sequenceUiScalar(objects[i-1]));restoreStates.push(restored['seq_step'+i+'_state']);restoreStateActual.push(sequenceUiScalar(states[i-1]));}
     var restoreMismatch=sequenceUiMismatches(restored,before,Object.keys(controller.schema)),count=0;for(var row=0;row<actual.length;row++)count+=actual[row].length;
     done({steps:16,stages:requested.length,values_checked:count,requested:requested,expected:expected,accepted:accepted,actual:actual,mismatches:mismatches,native_classes:classes,native_offsets:offsets,native_sizes:sizes,note_states_before:originalStates,note_states_during:noteStates,zero_baseline_accepted:zeroBaselineAccepted,zero_baseline_actual:zeroBaselineActual,restore_expected:original,restore_accepted:restoreAccepted,restore_actual:restoreActual,restore_states:restoreStates,restore_state_actual:restoreStateActual,restore_mismatches:restoreMismatch,all432_restored:restoreMismatch.length===0});
    },'All16 velocity step states restore');
   },'All16 velocity values restore');return;
  }
  if(requests[index]===0&&zeroBaselineAccepted.length===0){for(var reset=0;reset<16;reset++)send(objects[reset],'int',1);wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_velocity')!==1||sequenceUiScalar(objects[i-1])!==1)return false;return true;},function(){for(var i=1;i<=16;i++){zeroBaselineAccepted.push(value('seq_step'+i+'_velocity'));zeroBaselineActual.push(sequenceUiScalar(objects[i-1]));}stage(index);},'All16 clipped-zero velocity tests start from accepted1');return;}
  var requestedRow=[],expectedRow=[];for(var step=1;step<=16;step++){requestedRow.push(requests[index]);expectedRow.push(expectedStages[index]);send(objects[step-1],'int',requests[index]);}
  wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_velocity')!==expectedStages[index]||sequenceUiScalar(objects[i-1])!==expectedStages[index])return false;return true;},function(){
   var acceptedRow=[],actualRow=[];for(var i=1;i<=16;i++){var canonical=value('seq_step'+i+'_velocity'),widget=sequenceUiScalar(objects[i-1]);acceptedRow.push(canonical);actualRow.push(widget);if(canonical!==expectedRow[i-1]||widget!==expectedRow[i-1])mismatches.push({stage:index,step:i,requested:requests[index],expected:expectedRow[i-1],accepted:canonical,actual:widget});}
   requested.push(requestedRow);expected.push(expectedRow);accepted.push(acceptedRow);actual.push(actualRow);stage(index+1);
  },'All16 velocity widgets accept requested boundary'+requests[index]);
 }
 wait(function(){for(var i=1;i<=16;i++)if(value('seq_step'+i+'_state')!==1||Number(sequenceUI.parameters['seq_step'+i+'_state'])!==1)return false;return true;},function(){controller.sequencer_query();for(var i=1;i<=16;i++)noteStates.push(value('seq_step'+i+'_state'));stage(0);},'All16 velocity steps accept Note state');
}

function nativeSequenceProxies(done){
 nativeSequenceInboundLanes(function(inbound){
 var v=baseline(2);v.x_a_model=1;v.x_b_model=1;
 apply(v,function(){
 nativeSequenceVelocityBounds(function(velocityBounds){
  var before=controller.capture(),expected=clone(before),fields={seq_step16_pitch:65,seq_step16_velocity:111,seq_step16_gate:.375,seq_step16_state:2};
  for(var key in fields)if(Object.prototype.hasOwnProperty.call(fields,key))expected[key]=fields[key];
  send(sequencePatch.getnamed('ui_seq_step16_state'),'int',1);
  wait(function(){return value('seq_step16_state')===1&&Number(sequenceUI.parameters.seq_step16_state)===1;},function(){
   for(var key in fields)if(Object.prototype.hasOwnProperty.call(fields,key)&&key!=='seq_step16_state')send(sequencePatch.getnamed('ui_'+key),key.indexOf('_gate')>=0?'float':'int',fields[key]);
   wait(function(){for(var k in fields)if(Object.prototype.hasOwnProperty.call(fields,k)&&k!=='seq_step16_state'&&(value(k)!==fields[k]||sequenceUiScalar(sequencePatch.getnamed('ui_'+k))!==fields[k]))return false;return true;},function(){
    send(sequencePatch.getnamed('ui_seq_step16_state'),'int',2);
    wait(function(){for(var k in fields)if(Object.prototype.hasOwnProperty.call(fields,k)&&(value(k)!==fields[k]||sequenceUiScalar(sequencePatch.getnamed('ui_'+k))!==fields[k]))return false;return true;},function(){
   var accepted=controller.capture(),mismatches=sequenceUiMismatches(accepted,expected,Object.keys(controller.schema)),widgetValues={};for(var k in fields)if(Object.prototype.hasOwnProperty.call(fields,k))widgetValues[k]=sequenceUiScalar(sequencePatch.getnamed('ui_'+k));
   var velocityExact=velocityBounds.values_checked===64&&velocityBounds.stages===4&&velocityBounds.mismatches.length===0&&velocityBounds.all432_restored&&velocityBounds.restore_mismatches.length===0&&velocityBounds.native_offsets.every(function(x){return x===0;})&&velocityBounds.native_sizes.every(function(x){return x===128;})&&velocityBounds.native_classes.every(function(x){return x==='slider';})&&velocityBounds.note_states_during.every(function(x){return x===1;})&&velocityBounds.zero_baseline_accepted.every(function(x){return x===1;})&&velocityBounds.zero_baseline_actual.every(function(x){return x===1;});
   check('Real pitch, velocity, gate and Rest/Note/Tie widget callbacks change only their four values',mismatches.length===0&&value('play')===0&&!snapshot().running&&velocityExact,{widget_values:widgetValues,accepted_values:{pitch:accepted.seq_step16_pitch,velocity:accepted.seq_step16_velocity,gate:accepted.seq_step16_gate,state:accepted.seq_step16_state},unexpected_changes:mismatches,play:value('play'),running:snapshot().running,velocity_boundary_roundtrip:velocityBounds});
   var a=[],b=[];for(var step=1;step<=16;step++){a.push((step-8)/16);b.push((9-step)/16);expected['seq_lane1_step'+step]=a[step-1];expected['seq_lane2_step'+step]=b[step-1];}
   var targets=[target('x_a_position'),target('x_b_pan')],amounts=[.25,-.375];for(var lane=1;lane<=2;lane++){expected['seq_lane'+lane+'_target']=targets[lane-1];expected['seq_lane'+lane+'_amount']=amounts[lane-1];send(sequencePatch.getnamed('ui_seq_lane'+lane+'_target'),'int',targets[lane-1]);send(sequencePatch.getnamed('ui_seq_lane'+lane+'_amount'),'float',amounts[lane-1]);}
   send.apply(null,[sequencePatch.getnamed('sequence_lane_values_1'),'list'].concat(a));send.apply(null,[sequencePatch.getnamed('sequence_lane_values_2'),'list'].concat(b));
   wait(function(){var current=controller.capture();return sequenceUiMismatches(current,expected,Object.keys(controller.schema)).length===0;},function(){
    var after=controller.capture(),unexpected=sequenceUiMismatches(after,expected,Object.keys(controller.schema)),oldErrors=sequenceUiMismatches(after,before,controller.v8Parameters),laneValues=[sequenceUiList(sequencePatch.getnamed('sequence_lane_values_1')),sequenceUiList(sequencePatch.getnamed('sequence_lane_values_2'))];
    nativePerformReadoutRemap(function(displays){nativeSequenceAudibility(function(audibility){
     var displaysExact=displays.stages===12&&displays.fields_checked===192&&displays.mismatches.length===0&&displays.restore_mismatches.length===0,inboundExact=inbound.stages===2&&inbound.values_checked===64&&inbound.evidence.length===2&&inbound.mismatches.length===0;
     var audibilityExact=audibility.stages===24&&audibility.fields_checked===162&&audibility.mismatches.length===0&&audibility.restore_mismatches.length===0&&audibility.all432_restored&&audibility.view_restored;
     check('Both real multislider callbacks and destination/amount controls preserve all old base values',unexpected.length===0&&oldErrors.length===0&&sequenceUiEqual(laneValues[0],a)&&sequenceUiEqual(laneValues[1],b)&&value('play')===0&&!snapshot().running&&displaysExact&&inboundExact&&audibilityExact,{targets:targets,amounts:amounts,accepted_lane_values:laneValues,unexpected_changes:unexpected,old326_mismatches:oldErrors,play:value('play'),running:snapshot().running,perform_native_readouts:displays,lane_inbound_readback:inbound,sequencer_dependency_audibility:audibility});
     done({step_values:widgetValues,lane_targets:targets,lane_amounts:amounts,old_values_unchanged:oldErrors.length===0,perform_native_fields_checked:displays.fields_checked,perform_native_display_mismatches:displays.mismatches,perform_restore_mismatches:displays.restore_mismatches,lane_inbound_values_checked:inbound.values_checked,lane_inbound_mismatches:inbound.mismatches,velocity_boundary_values_checked:velocityBounds.values_checked,velocity_boundary_mismatches:velocityBounds.mismatches,velocity_all432_restored:velocityBounds.all432_restored,sequencer_dependency_stages:audibility.stages,sequencer_dependency_fields_checked:audibility.fields_checked,sequencer_dependency_mismatches:audibility.mismatches,sequencer_dependency_all432_restored:audibility.all432_restored});
    });});
   },'Accepted native modulation-lane callbacks');
    },'Accepted native Tie state after note-field edits');
   },'Accepted native note fields before Tie state');
  },'Native proxy edit begins in Note state');
 });
 });
 });
}

function nativeSequencePaging(done){
 send(p.getnamed('view'),'int',5);var before=controller.capture(),undoBefore=controller.soundUndoStack.length,sequenceBefore=clone(snapshot().parameters),startingView=controller.panelView;
 send(p.getnamed('perform_view_button'),'bang');
 wait(function(){return controller.panelView===1&&p.getnamed('synth_perform').hidden!==true&&p.getnamed('synth_perform').hidden!==1;},function(){
  var perform={panel_view:controller.panelView,perform_visible:p.getnamed('synth_perform').hidden!==true&&p.getnamed('synth_perform').hidden!==1,expanded_hidden:p.getnamed('expanded_performance').hidden===true||p.getnamed('expanded_performance').hidden===1};
  send(p.getnamed('panel_view_button'),'bang');
  wait(function(){return controller.panelView===0&&p.getnamed('expanded_performance').hidden!==true&&p.getnamed('expanded_performance').hidden!==1;},function(){
   var after=controller.capture(),unchanged=sequenceUiEqual(before,after),undoAfter=controller.soundUndoStack.length,scope=value('view'),panel={panel_view:controller.panelView,expanded_visible:p.getnamed('expanded_performance').hidden!==true&&p.getnamed('expanded_performance').hidden!==1,perform_hidden:p.getnamed('synth_perform').hidden===true||p.getnamed('synth_perform').hidden===1};
   check('Actual Panel/Perform buttons change views without changing sound, scope or Undo',perform.perform_visible&&perform.expanded_hidden&&panel.expanded_visible&&panel.perform_hidden&&unchanged&&scope===5&&undoBefore===undoAfter,{starting_panel_view:startingView,perform:perform,panel:panel,all432_unchanged:unchanged,scope_view:scope,undo_before:undoBefore,undo_after:undoAfter});
   var mismatch=[],allVisible=true;for(var n=1;n<=16;n++)for(var i=0;i<4;i++){var key='seq_step'+n+'_'+['pitch','velocity','gate','state'][i],object=sequencePatch.getnamed('ui_'+key);if(sequenceUiScalar(object)!==after[key])mismatch.push(key);if(object.hidden===true||object.hidden===1)allVisible=false;}
   var actual=snapshot(),window=windowState(),patternsEqual=sequenceUiEqual(actual.parameters,sequenceBefore);
   check('Paging keeps the real Sequence Editor, all step widgets and saved patterns intact',window.visible===true&&allVisible&&mismatch.length===0&&patternsEqual&&!actual.running&&value('play')===0,{sequence_window:window,all_step_widgets_visible:allVisible,step_widget_mismatches:mismatch,all106_sequence_values_unchanged:patternsEqual,running:actual.running,play:value('play')});
   done({perform:perform,panel:panel,all432_unchanged:unchanged,undo_unchanged:undoBefore===undoAfter,scope_view:scope,sequence_widgets_unchanged:mismatch.length===0});
  },'Native Panel button visibility');
 },'Native Perform button visibility');
}
