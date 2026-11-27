/* Passive monitor view. Native measurement remains in Monitor.maxpat. */
autowatch = 1;
inlets = 1;
outlets = 0;
var host = this;
var parentId = String(jsarguments[1]);
var snapshotTask = null;
var snapshotGeneration = 0;
var fields = {tuner_note:1,tuner_frequency:1,tuner_cents:1,tuner_status:1,
              output_rms_l:1,output_rms_r:1,guard_status:1};

function object(name) { try { return host.patcher.getnamed(name); } catch (e) { return null; } }
function set(name, value) { var o=object(name); if(o)o.message('set',value); }
function send(command, value) {
    if(arguments.length>1)messnamed(parentId+'-monitor-command',command,value);
    else messnamed(parentId+'-monitor-command',command);
}
function compactStatus(text) {
    if(text.indexOf('Stable estimate')===0)return 'Stable estimate';
    if(text.indexOf('Changing measurement')===0)return 'Changing source';
    if(text.indexOf('Changing estimate')===0)return 'Changing estimate';
    if(text.indexOf('Audio is stopped')===0)return 'Audio stopped';
    if(text.indexOf('No reliable')===0)return 'No estimate';
    return text;
}
function field(name) {
    name=String(name);if(!fields[name])return;
    var args=arrayfromargs(arguments);args.shift();var value=args.join(' ');
    if(name==='tuner_status'){
        set(name,compactStatus(value));var o=object(name);if(o)o.message('sendbox','hint',value);
    }else set(name,value);
}
function state(name, value) {
    if(name==='source'){
        value=Number(value);if(isFinite(value)&&value>=0&&value<=5)set('tuner_source',Math.round(value));
    }else if(name==='reference'){
        value=Number(value);if(isFinite(value)&&value>=400&&value<=480)set('reference_label','A4 = '+value.toFixed(1)+' Hz');
    }
}
function style(name, active) {
    if(name!=='tuner_cents')return;
    var o=object(name),on=Number(active)>0;
    if(o)o.message('textcolor',on?0.73:0.93,on?0.90:0.95,on?0.43:0.95,1);
}
function source(value) {
    value=Number(value);if(!isFinite(value))return;
    send('source',Math.max(0,Math.min(5,Math.round(value))));
}
function details() { messnamed(parentId+'-monitor-open','bang'); }
function reset() { send('reset'); }
function init() {
    if(snapshotTask){snapshotTask.cancel();if(snapshotTask.freepeer)snapshotTask.freepeer();}
    send('snapshot');
    // The strip and its measurement companion may initialize in either order.
    var generation=++snapshotGeneration;
    var task=new Task(function(){
        if(generation!==snapshotGeneration)return;
        send('snapshot');snapshotTask=null;if(task.freepeer)task.freepeer();
    },host);
    snapshotTask=task;task.schedule(120);
}
function notifydeleted() {
    snapshotGeneration++;
    if(snapshotTask){snapshotTask.cancel();if(snapshotTask.freepeer)snapshotTask.freepeer();snapshotTask=null;}
}
