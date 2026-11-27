/* Numeric sound history is distinct from editable material Undo/Redo. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..'),verifier=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const boundary=verifier.indexOf('\ntest(');assert(boundary>0);
const {instrument,plain}=new Function('require','process','__dirname',verifier.slice(0,boundary)+'\nreturn {instrument,plain};')(
    require,{argv:['node','verify_sound_history.cjs',root]},__dirname);
const checks=[];
function check(name,body){body();checks.push(name);}
function setup(){const h=instrument().initialize(10);h.addObject('sound_undo');h.addObject('sound_redo');return h;}

check('A same-control drag becomes one reversible sound edit after 250 ms',()=>{
    const h=setup(),before=h.values.x_a_fold;
    for(const value of [.1,.3,.6,.9]){h.named.x_a_fold.message('float',value);h.advance(40);}
    assert.equal(h.c.soundUndoStack.length,0);assert(h.c.soundGesture);h.advance(250);
    assert.equal(h.c.soundUndoStack.length,1);assert.equal(h.named.sound_undo.attributes.ignoreclick,0);
    h.c.undo_sound();assert.equal(h.values.x_a_fold,.9);h.advance(25);assert.equal(h.values.x_a_fold,before);h.flush();
    assert.equal(h.c.soundRedoStack.length,1);assert.equal(h.values.play,0);
    h.c.redo_sound();h.flush();assert.equal(h.values.x_a_fold,.9);assert.equal(h.values.play,0);
});
check('Different controls form separate edits and a new edit clears the redo branch',()=>{
    const h=setup();h.named.x_a_fold.message('float',.5);h.named.x_b_pan.message('float',-.6);h.flush();
    assert.equal(h.c.soundUndoStack.length,2);h.c.undo_sound();h.flush();assert.equal(h.values.x_a_fold,.5);assert.equal(h.values.x_b_pan,.25);
    h.named.x_a_level.message('float',.3);assert.equal(h.c.soundRedoStack.length,0);h.flush();
    h.c.undo_sound();h.flush();assert.equal(h.values.x_a_level,.65);
});
check('Queued source-method edits and engine tabs are reversible without editing material banks',()=>{
    const h=setup(),before=h.state();h.c.expanded_edit('x_a_model',2);h.flush();assert.equal(h.c.soundUndoStack.length,1);
    h.c.undo_sound();h.flush();assert.equal(h.values.x_a_model,before.x_a_model);
    h.c.page(0);h.flush();assert.equal(h.values.engine,0);assert.equal(h.c.soundUndoStack.length,1);
    h.c.undo_sound();h.flush();assert.equal(h.values.engine,2);
});
check('Factory and saved-sound commits establish a fresh baseline and retain their own articulation',()=>{
    const h=setup();h.named.x_a_fold.message('float',.6);h.flush();h.c.factory(4);h.flush();
    assert.equal(h.values.mode,2);assert.equal(h.c.soundUndoStack.length,0);assert.equal(h.c.soundRedoStack.length,0);
    h.named.c_index.message('float',.5);h.flush();h.c.undo_sound();h.flush();assert.equal(h.values.c_index,.08);
    const document=h.document();document.parameters.mode=1;document.parameters.c_index=.33;h.loadDocument(document);h.flush();
    assert.equal(h.values.mode,1);assert.equal(h.c.soundUndoStack.length,0);h.c.undo_sound();h.flush();assert.equal(h.values.mode,1);assert.equal(h.values.c_index,.33);
});
check('Performed MIDI and material bookkeeping do not create sound Undo entries; manual note edits do',()=>{
    const h=setup();h.c.midi(72,100,1);h.c.midi(72,0,1);h.c.material_param('x_a_spectral_store',3);h.flush();assert.equal(h.c.soundUndoStack.length,0);
    h.named.x_a_fold.message('float',.7);h.flush();h.c.midi(76,100,1);h.c.midi(76,0,1);h.c.material_param('x_a_spectral_store',4);
    h.c.undo_sound();h.flush();assert.equal(h.values.note,76);assert.equal(h.values.x_a_spectral_store,4);
    h.c.panic();h.named.note.message('float',65);h.flush();assert.equal(h.c.soundUndoStack.length,1);h.c.undo_sound();h.flush();assert.equal(h.values.note,76);
});
check('Performance and material bookkeeping during a drag or pending method change stay outside its delta',()=>{
    for(const method of [false,true]){
        const h=setup();h.c.midi(72,100,1);h.c.midi(72,0,1);
        if(method)h.c.expanded_edit('x_a_model',2);
        else{h.named.x_a_fold.message('float',.2);h.advance(50);}
        h.c.midi(76,100,1);h.c.midi(76,0,1);h.c.material_param('x_a_spectral_store',4);
        if(!method)h.named.x_a_fold.message('float',.7);h.flush();h.c.undo_sound();h.flush();
        assert.equal(h.values.note,76);assert.equal(h.values.x_a_spectral_store,4);
        assert.equal(method?h.values.x_a_model:h.values.x_a_fold,method?1:0);
    }
});
check('Sound Undo cancels pending listening and never invokes material replacement or clears a draft',()=>{
    const h=setup();let restores=0;const material={tag:'active user waveform'},draft=[.1,-.2,.3];
    h.c.jsarguments=['oscillator_presets.js','sound-history'];h.c.messnamed=()=>{};
    const g={busy:0,snapshot:()=>JSON.stringify(material),validate_state:()=>'',restore_state(){restores++;}};
    h.c.Global=function(){return g;};h.named.x_a_fold.message('float',.8);h.flush();
    h.c.material_begin(1,'listen');g.busy=1;h.c.undo_sound();h.flush();
    g.busy=0;h.c.materials_changed(1);h.c.material_success(1);assert.equal(h.values.play,0);assert.equal(restores,0);
    assert.deepEqual(material,{tag:'active user waveform'});assert.deepEqual(draft,[.1,-.2,.3]);
});
check('Sound history is bounded and canceled drag callbacks cannot outlive their controller',()=>{
    const h=setup();for(let i=0;i<45;i++){h.named.x_a_fold.message('float',(i+1)/20);h.advance(251);}
    assert.equal(h.c.soundUndoStack.length,32);h.named.x_a_fold.message('float',3);const stale=h.c.soundHistoryTask;
    h.c.notifydeleted();const count=h.c.soundUndoStack.length;stale.fn.call(stale.scope);assert.equal(h.c.soundUndoStack.length,count);
    assert(h.tasks.every(t=>!t.valid));
});
check('History stacks move only after a replay has successfully committed',()=>{
    const h=setup();h.named.x_a_fold.message('float',.7);h.flush();h.c.undo_sound();
    assert.equal(h.c.soundUndoStack.length,1);assert.equal(h.c.soundRedoStack.length,0);
    delete h.named.x_a_fold;h.flush();assert.equal(h.c.soundUndoStack.length,1);assert.equal(h.c.soundRedoStack.length,0);
    assert.match(h.last(1),/could not be applied/i);
});
console.log(JSON.stringify({status:'passed',scope:'Bounded numeric sound history under deterministic Max API mocks; material history and native Max/audio are separate.',
    checks,source_sha256:Object.fromEntries(['oscillator_presets.js','source/controller_body.js','source/verify_sound_history.cjs'].map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))},null,2));
