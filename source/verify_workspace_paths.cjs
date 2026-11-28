'use strict';
const assert=require('node:assert/strict'),fs=require('node:fs'),os=require('node:os'),path=require('node:path');
const mod=require('../workspace_paths.cjs');
const root=fs.mkdtempSync(path.join(os.tmpdir(),'dualosc-workspace-paths-'));
let checks=[];function check(name,fn){fn();checks.push({name,passed:true});}
function checkpoint(session,slot,at,overrides={}){
 const dir=path.join(root,'session-'+session);fs.mkdirSync(dir,{recursive:true});
 const file=path.join(dir,'autosave-'+slot+'.json');fs.writeFileSync(file,JSON.stringify({format:'dual-oscillator/5',parameters:{engine:2},workspace:{format:mod.WORKSPACE_FORMAT,savedAt:at},...overrides}));return file;
}
try {
 check('Fresh startup creates a private empty session without a recovery candidate',()=>{
  const r=mod.prepareWorkspace('fresh',root);assert.equal(r.previousPath,'');assert.equal(r.savedAt,'');assert(fs.statSync(r.sessionPath).isDirectory());assert.equal(fs.readdirSync(r.sessionPath).length,0);
 });
 const first=checkpoint('earlier','a','2026-01-01T12:00:00.000Z');
 check('Startup discovers an earlier completed checkpoint without modifying it',()=>{
  const before=fs.readFileSync(first),time=fs.statSync(first).mtimeMs,r=mod.prepareWorkspace('new',root);assert.equal(r.previousPath,first);assert.equal(r.savedAt,'2026-01-01T12:00:00.000Z');assert.deepEqual(fs.readFileSync(first),before);assert.equal(fs.statSync(first).mtimeMs,time);
 });
 check('Malformed or incomplete newer files do not hide a good older checkpoint',()=>{
  const broken=path.join(root,'session-broken');fs.mkdirSync(broken);fs.writeFileSync(path.join(broken,'autosave-a.json'),'{');
  checkpoint('incomplete','a','2026-02-01T12:00:00.000Z',{workspace:{savedAt:'2026-02-01T12:00:00Z'}});
  assert.equal(mod.prepareWorkspace('third',root).previousPath,first);
 });
 check('Current session is excluded from previous-session discovery',()=>{
  const own=checkpoint('own','a','2026-03-01T12:00:00.000Z');assert.notEqual(mod.prepareWorkspace('own',root).previousPath,own);
 });
 check('Missing or escaping source audio rejects that checkpoint for recovery',()=>{
  const bad=checkpoint('badsource','a','2026-04-01T12:00:00.000Z',{materials:{sides:[{source:{frames:2,path:'../outside.wav'}},{source:{frames:0,path:''}}]}});assert.equal(mod.inspectCheckpoint(bad),null);
 });
 check('Portable source sidecars are checked before offering recovery',()=>{
  const good=checkpoint('audio','b','2026-05-01T12:00:00.000Z',{materials:{sides:[{source:{frames:2,path:'source.wav'}},{source:{frames:0,path:''}}]}});assert.equal(mod.inspectCheckpoint(good),null);fs.writeFileSync(path.join(path.dirname(good),'source.wav'),'fixture');assert(mod.inspectCheckpoint(good));
 });
 check('Session traversal and symlink destinations are rejected',()=>{
  for(const id of ['../escape','..','a/b',''])assert.throws(()=>mod.prepareWorkspace(id,root));
  fs.symlinkSync(os.tmpdir(),path.join(root,'session-symlink'));assert.throws(()=>mod.prepareWorkspace('symlink',root));
 });
 check('Discovery never follows symlink checkpoints',()=>{
  const dir=path.join(root,'session-linkfile');fs.mkdirSync(dir);fs.symlinkSync(first,path.join(dir,'autosave-a.json'));assert.equal(mod.inspectCheckpoint(path.join(dir,'autosave-a.json')),null);
 });
 check('Latest capture wins even when an older snapshot completes later',()=>{
  const newer=checkpoint('capture-order','a','2026-09-02T00:00:00.000Z'),older=checkpoint('capture-order','b','2026-09-01T00:00:00.000Z');
  fs.utimesSync(older,new Date('2026-10-01'),new Date('2026-10-01'));assert.equal(mod.prepareWorkspace('capture-reader',root).previousPath,newer);
 });
 check('Pending close journal replays before discovery; stale, escaped and incomplete requests are ignored',()=>{
  const dir=path.join(root,'session-journal');fs.mkdirSync(dir);
  const destination=path.join(dir,'autosave-a.json'),calls=[];
  function journal(token,at,dest=destination){const document={format:'dual-oscillator/5',parameters:{engine:2},workspace:{format:mod.WORKSPACE_FORMAT,savedAt:at}};const file=path.join(dir,'.dualosc-save-'+token+'.request.json');fs.writeFileSync(file,JSON.stringify({format:'dual-oscillator-save/1',token,destination:dest,document,assets:[],bindings:[]}));return file;}
  journal('valid','2026-10-03T00:00:00.000Z');journal('stale','2026-10-01T00:00:00.000Z');journal('escape','2026-10-05T00:00:00.000Z',path.join(root,'outside.json'));journal('incomplete','2026-10-04T00:00:00.000Z');
  const result=mod.prepareWorkspace('journal-reader',root,file=>{const request=JSON.parse(fs.readFileSync(file));calls.push(request.token);if(request.token==='incomplete')throw Error('missing PCM');fs.writeFileSync(request.destination,JSON.stringify(request.document));});
  assert.equal(result.previousPath,destination);assert.equal(result.savedAt,'2026-10-03T00:00:00.000Z');assert.deepEqual(calls,['stale','valid','incomplete']);
  const again=[];mod.prepareWorkspace('journal-reader2',root,file=>{again.push(JSON.parse(fs.readFileSync(file)).token);throw Error('missing PCM');});assert.deepEqual(again,['incomplete']);
 });
 check('Sidecar symlinks cannot escape the workspace session',()=>{
  const file=checkpoint('symlink-audio','a','2026-11-01T00:00:00Z',{materials:{sides:[{source:{frames:2,path:'source.wav'}},{source:{frames:0,path:''}}]}});fs.symlinkSync(first,path.join(path.dirname(file),'source.wav'));assert.equal(mod.inspectCheckpoint(file),null);
 });
 const report={status:'passed',scope:'Node filesystem workspace discovery and isolation; not native Max.',checks,checks_passed:checks.length};
 fs.writeFileSync(path.resolve(__dirname,'../verification_workspace_paths.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report));
}finally{fs.rmSync(root,{recursive:true,force:true});}
