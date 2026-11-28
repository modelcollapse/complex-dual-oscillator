'use strict';
// Test adapter for the existing in-memory Max File harness. The production
// worker's atomic publication and hash deduplication run against real disk in
// verify_save_safety.cjs; this adapter preserves decoder/restore soak coverage.
const assert = require('assert/strict');
let serial = 0;
module.exports = function portableMaterial(e, presetPath, materialText) {
    const c=e.context,token='material-fixture-'+(++serial);
    const drafts=c.draft_snapshot(),before=c.snapshot();
    const selection=[c.selectedSide,c.selectedFrame,c.selectedPartial];
    const generation=c.generation,undo=c.assets.undo_count,redo=c.assets.redo_count;
    const prepared=JSON.parse(c.prepare_bundle_save(presetPath,JSON.stringify({materials:JSON.parse(materialText),scene_materials_a:null,scene_materials_b:null}),token));
    const paths=prepared.assets.map((asset,index)=>{
        const file=new c.File(asset.path,'read');assert(file.isopen,'Staged source is unavailable');
        const bytes=Buffer.from(file.bytes());file.close();
        const name='fixture-collected-'+serial+'-'+index+'.wav',target=c.dirname(presetPath)+name;
        e.files[target]=bytes;
        return {id:asset.id,path:target,name};
    });
    for(const binding of prepared.bindings){
        assert.equal(binding.field,'materials');
        prepared.states.materials.sides[binding.side].source.path=paths[binding.asset].name;
    }
    c.bundle_committed(JSON.stringify(paths));
    assert.equal(c.snapshot(),before,'Staging a save must not change applied material');
    assert.equal(c.draft_snapshot(),drafts,'Staging a save must preserve unfinished edits');
    assert.deepEqual([c.selectedSide,c.selectedFrame,c.selectedPartial],selection);
    assert.equal(c.generation,generation);assert.equal(c.assets.undo_count,undo);assert.equal(c.assets.redo_count,redo);
    return JSON.stringify(prepared.states.materials);
};
