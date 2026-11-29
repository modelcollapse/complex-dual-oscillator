const fs=require('fs'),vm=require('vm'),assert=require('assert');
const metadata=JSON.parse(fs.readFileSync('source/speech_catalog.json','utf8')),context={};vm.createContext(context);vm.runInContext(fs.readFileSync('speech_catalog.js','utf8'),context);
assert.deepEqual(JSON.parse(JSON.stringify(context.speechCatalog)),metadata);
let words=0,modeMappings=0,centers=0,intervals=0,safeBanks=0;
for(const b of metadata.banks){
 for(let previous=-1;previous<5;previous++){assert.equal(context.speechCatalogBankIndex(context.speechCatalogHarmonics(b.index),previous),b.index);safeBanks++;}
 assert.equal(context.speechCatalogWordIndex(b.index,0,true),0);assert.equal(context.speechCatalogWordIndex(b.index,1,true),b.words.length-1);
 assert.equal(context.speechCatalogWordIndex(b.index,0,false),0);assert.equal(context.speechCatalogWordIndex(b.index,1,false),b.words.length-1);
 for(const w of b.words){
  for(const speed of [-1,0,1])for(const character of [0,.4,.5,.6,1]){const correction=character<.4?(character-.4)*-45:character>.6?(character-.6)*-45:0;assert.equal(context.speechCatalogDurationMs(b.index,w.index,speed,character),Math.ceil((w.end_frame_exclusive-w.start_frame)*25*Math.pow(2,(-24*speed+correction)/12)));}
  assert(context.speechCatalogDurationMs(b.index,w.index,-1,.5)>context.speechCatalogDurationMs(b.index,w.index,0,.5));assert(context.speechCatalogDurationMs(b.index,w.index,0,.5)>context.speechCatalogDurationMs(b.index,w.index,1,.5));
  const id=context.speechCatalogWordId(b.index,w.index),byId=context.speechCatalogWordById(id);assert.equal(byId.bank,b.index);assert.equal(byId.index,w.index);assert.equal(byId.word.name,w.name);assert.equal(byId.globalWordId,id);assert(Number.isFinite(context.speechCatalogDurationMs(b.index,w.index,0,.5)));
  words++;assert.equal(context.speechCatalogWord(b.index,w.index).name,w.name);
  for(const triggered of [false,true]){const morph=context.speechCatalogMorph(b.index,w.index,triggered);assert.equal(context.speechCatalogWordIndex(b.index,morph,triggered),w.index);centers++;}
  const lo=w.index/b.words.length,hi=(w.index+1)/b.words.length;
  assert.equal(context.speechCatalogWordIndex(b.index,lo+1e-10,true),w.index);assert.equal(context.speechCatalogWordIndex(b.index,hi-1e-10,true),w.index);intervals+=2;
  for(let mode=0;mode<3;mode++)for(let routing=0;routing<2;routing++){
   const triggered=mode===2||(mode===1&&routing===1);assert.equal(context.speechCatalogTriggered(mode,routing),triggered);
   const morph=context.speechCatalogMorph(b.index,w.index,context.speechCatalogTriggered(mode,routing));assert.equal(morph,triggered?w.trigger_morph:w.scan_morph);assert.equal(context.speechCatalogWordIndex(b.index,morph,triggered),w.index);modeMappings++;
  }
 }
}
for(const invalid of [-1,5,1.1,Infinity,NaN])assert.equal(context.speechCatalogBank(invalid),null);
for(const invalid of [-1,999,1.1,Infinity,NaN])assert.equal(context.speechCatalogWord(0,invalid),null);
for(const invalid of [Infinity,NaN])assert.equal(context.speechCatalogWordIndex(0,invalid,true),-1);
assert.equal(context.speechCatalogWordIndex(0,-4,true),0);assert.equal(context.speechCatalogWordIndex(0,4,true),6);
assert.equal(context.speechCatalogBankIndex(1/3,4),-1);assert.equal(context.speechCatalogBankIndex(0,4),-1);
assert.equal(words,92);assert.equal(modeMappings,552);assert.equal(centers,184);assert.equal(intervals,184);assert.equal(safeBanks,30);
console.log(JSON.stringify({passed:true,all_words:words,mode_and_routing_mappings:modeMappings,center_round_trips:centers,trigger_interval_edges:intervals,safe_bank_transitions:safeBanks,duration_formula_cases:1380,endpoints_verified:true,invalid_inputs_verified:true}));
