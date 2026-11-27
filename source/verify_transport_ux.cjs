/* Deterministic parent transport verification. Does not launch Max or audio. */
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const verifier=fs.readFileSync(path.join(__dirname,'validate_controller.cjs'),'utf8');
const boundary=verifier.indexOf('\ntest(');assert(boundary>0);
const {instrument,plain}=new Function('require','process','__dirname',verifier.slice(0,boundary)+'\nreturn {instrument,plain};')(
    require,{argv:['node','verify_transport_ux.cjs',root]},__dirname);
const checks=[];
function check(name,body){body();checks.push(name);}
function setup(id='transport'){
    const h=instrument().initialize(10),bus=[];
    h.c.jsarguments=['oscillator_presets.js',id];h.c.messnamed=(...args)=>bus.push(args);
    const g={busy:0,snapshot:()=>JSON.stringify({tag:'current'}),validate_state:()=>'',resolve_state:s=>s};
    h.c.Global=function(name){assert.equal(name,'dualosc_assets_'+id);return g;};
    return Object.assign(h,{bus,g,id});
}
function begin(h,token,policy){h.c.material_begin(token,policy);h.g.busy=1;h.c.materials_changed(0);}
function success(h,token){h.g.busy=0;h.c.materials_changed(1);h.c.material_success(token);}
function failure(h,token){h.g.busy=0;h.c.material_failure(token);h.c.materials_changed(1);}
function state(h){return h.bus.filter(m=>m[1]==='transport_state').at(-1)?.slice(2);}

check('Keep preserves stopped or playing transport only after its exact successful operation',()=>{
    for(const playing of [0,1]){
        const h=setup();h.named.play.message('int',playing);const before=h.state(),epoch=h.c.transportEpoch;
        begin(h,1,'keep');assert.equal(h.values.play,0);assert.equal(h.c.transportEpoch,epoch);
        assert.deepEqual(state(h),[0,1,playing]);
        h.g.busy=0;h.c.materials_changed(1);assert.equal(h.values.play,0,'Generic ready must not authorize playback');
        h.c.material_success(1);assert.equal(h.values.play,playing);assert.deepEqual(h.state(),before);
        assert.deepEqual(state(h),[playing,0,0]);
    }
});
check('Listen starts once from either state, whereas none never starts',()=>{
    for(const policy of ['listen','none'])for(const playing of [0,1]){
        const h=setup();h.named.play.message('int',playing);const before=h.state();
        begin(h,1,policy);success(h,1);assert.equal(h.values.play,policy==='listen'?1:0);
        const writes=h.events.filter(e=>e.kind==='control'&&e.name==='play').length;
        h.c.material_success(1);assert.equal(h.events.filter(e=>e.kind==='control'&&e.name==='play').length,writes);
        assert.deepEqual(h.state(),before,'Listening must not switch engine, source method or sound values');
    }
});
check('Explicit editor Stop and the main STOP click cancel pending listening even when actual play is zero',()=>{
    for(const stop of [h=>h.c.expanded_command('stop'),h=>h.named.play.message('int',1),h=>h.named.play.message('int',0)]){
        const h=setup();begin(h,1,'listen');assert.equal(h.named.play.attributes.text,'STOP');
        const at=h.bus.length;
        stop(h);assert.equal(h.values.play,0);assert.deepEqual(state(h),[0,1,0]);
        assert(h.bus.slice(at).filter(m=>m[0]===h.id+'-transport-output').every(m=>m[2]===0),'STOP must never emit an accepted DSP start');
        success(h,1);assert.equal(h.values.play,0);assert.equal(h.named.play.attributes.text,'PLAY');
    }
});
check('Explicit Play while updating is rejected with clear status and cannot become a delayed start',()=>{
    const h=setup();begin(h,1,'listen');h.c.expanded_command('play');
    assert.equal(h.values.play,0);assert.match(h.last(1),/updating.*stopped/i);
    success(h,1);assert.equal(h.values.play,0);
    h.g.busy=1;h.c.expanded_command('play');assert.equal(h.values.play,0);
    h.g.busy=0;h.c.materials_changed(1);assert.equal(h.values.play,0);
});
check('PANIC, factory selection, saved sound requests and scene material requests supersede pending listening',()=>{
    const actions=[h=>h.c.panic(),h=>h.c.factory(0),h=>h.loadDocument(h.document()),h=>{
        h.c.sceneMaterialsA={tag:'different'};h.c.morph(0);
    }];
    for(const action of actions){const h=setup();begin(h,1,'listen');action(h);success(h,1);assert.equal(h.values.play,0);h.c.notifydeleted();}
});
check('Failures and obsolete completion tokens never revive playback or disturb a newer operation',()=>{
    const h=setup();begin(h,1,'listen');failure(h,1);assert.equal(h.values.play,0);
    begin(h,2,'listen');h.c.material_success(1);h.c.material_failure(1);assert.equal(h.c.transportOperation.token,2);assert.equal(h.values.play,0);
    h.c.material_begin(1,'listen');assert.equal(h.c.transportOperation.token,2);
    success(h,2);assert.equal(h.values.play,1);
    begin(h,3,'keep');failure(h,3);assert.equal(h.values.play,0);h.c.material_success(3);assert.equal(h.values.play,0);
});
check('Instance deletion invalidates callbacks without touching deleted UI objects',()=>{
    const h=setup();begin(h,1,'listen');h.c.notifydeleted();const events=h.events.length,bus=h.bus.length;
    h.c.material_success(1);h.c.material_failure(1);h.c.material_begin(2,'listen');h.c.expanded_command('play');h.c.transport_query();
    assert.equal(h.events.length,events);assert.equal(h.bus.length,bus);assert.equal(h.values.play,0);
});
check('Transport and engine reflection are instance scoped, queryable and silent toward playback',()=>{
    const a=setup('A'),b=setup('B');a.c.expanded_command('play');begin(b,1,'listen');
    const before=a.events.filter(e=>e.kind==='control'&&e.name==='play').length;
    a.c.transport_query();assert.deepEqual(state(a),[1,0,0]);assert.deepEqual(state(b),[0,1,1]);
    assert.equal(a.events.filter(e=>e.kind==='control'&&e.name==='play').length,before);
    assert(a.bus.every(m=>m[0].startsWith('A-')));assert(b.bus.every(m=>m[0].startsWith('B-')));
    assert(a.bus.some(m=>m[1]==='engine_context'&&m[2]===2));
    a.named.engine.message('int',0);assert.match(a.labels.engine_context,/Coupled.*Expanded/);
    assert(a.bus.some(m=>m[1]==='engine_context'&&m[2]===0));
    a.named.play.message('int',0);assert.deepEqual(state(a),[0,0,0]);success(b,1);assert.equal(a.values.play,0);assert.equal(b.values.play,1);
});
check('The actual material manager protocol integrates keep, listen, Stop and rollback failure with the parent',()=>{
    const verifier=fs.readFileSync(path.join(__dirname,'verify_materials.cjs'),'utf8');
    const boundary=verifier.indexOf('\nconst e=environment(),c=e.context;');assert(boundary>0);
    const {environment}=new Function('require','__dirname',verifier.slice(0,boundary)+'\nreturn {environment};')(require,__dirname);
    const m=environment(),h=setup('1234'),g=m.globals.dualosc_assets_1234;
    h.g=g;h.c.Global=function(name){assert.equal(name,'dualosc_assets_1234');return g;};
    const send=m.context.messnamed,output=m.context.outlet;
    m.context.messnamed=function(name,...args){
        send(name,...args);
        if(name==='1234-material-transport'){assert.equal(typeof h.c[args[0]],'function');h.c[args[0]](...args.slice(1));}
        else if(name==='1234-expanded-mute')h.c.material_mute();
        else if(name==='1234-expanded-ui')h.c.material_param(...args);
    };
    m.context.outlet=function(n,...args){output(n,...args);if(n===2&&args[0]==='ready')h.c.materials_changed(args[1]);};
    m.context.init();m.flush();assert.equal(h.values.play,0);assert.equal(h.c.transportOperation,null);
    h.c.expanded_command('play');m.context.edit('generate','keep',0,.4,.5);assert.equal(h.values.play,0);
    m.advance(59);assert.equal(h.values.play,0);m.flush();assert.equal(h.values.play,1);
    m.context.edit('generate','listen',1,.3,.6);h.c.expanded_command('stop');m.flush();assert.equal(h.values.play,0);
    m.context.draft_points(...Array.from({length:128},(_,i)=>Math.sin(2*Math.PI*i/128)));
    m.context.edit('apply_draw','listen');m.flush();assert.equal(h.values.play,1);
    const before=g.snapshot(),buffer=m.context.buffer('wtA'),poke=buffer.poke;let fail=true;
    buffer.poke=function(...args){if(fail){fail=false;throw Error('Injected native write failure');}return poke.apply(this,args);};
    m.context.edit('generate','listen',2,.2,.7);m.flush();assert.equal(h.values.play,0);
    assert.equal(g.snapshot(),before,'A failed apply must roll back the previous playable state');assert.equal(h.c.transportOperation,null);
    h.c.materials_changed(1);assert.equal(h.values.play,0);
});
check('Only accepted parent playback reaches the serialized main audio mute and DSP-start graph',()=>{
    const p=JSON.parse(fs.readFileSync(path.join(root,'Complex_Dual_Oscillator.maxpat'),'utf8')).patcher;
    const boxes=p.boxes.map(e=>e.box),byId=Object.fromEntries(boxes.map(b=>[b.id,b]));
    const play=boxes.find(b=>b.varname==='play'),accepted=boxes.find(b=>b.text==='r #0-transport-output');assert(play&&accepted);
    const following=id=>p.lines.filter(e=>e.patchline.source[0]===id).map(e=>byId[e.patchline.destination[0]]);
    const raw=following(play.id);assert.equal(raw.length,1);assert.equal(raw[0].text,'prepend play_changed');
    const outputs=following(accepted.id).map(b=>b.text);assert(outputs.includes('pack 0. 35'));assert(outputs.includes('sel 1'));
});
console.log(JSON.stringify({status:'passed',scope:'Parent transport state and operation identity under deterministic Max API mocks; not native Max/audio.',
    checks,source_sha256:Object.fromEntries(['oscillator_presets.js','oscillator_materials_v061.js','source/controller_body.js','source/verify_transport_ux.cjs'].map(f=>[f,crypto.createHash('sha256').update(fs.readFileSync(path.join(root,f))).digest('hex')]))},null,2));
