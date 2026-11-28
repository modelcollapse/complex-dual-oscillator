/* Local workspace discovery. Copyright 2026 Bryan Abdul Collins. MIT. */
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const WORKSPACE_FORMAT = 'dual-oscillator-workspace/1';
const MAX_JSON_BYTES = 64 * 1024 * 1024;

function defaultRoot() {
    const base = process.platform === 'darwin' ? path.join(os.homedir(), 'Library', 'Application Support')
        : process.platform === 'win32' ? (process.env.APPDATA || path.join(os.homedir(), 'AppData', 'Roaming'))
        : (process.env.XDG_STATE_HOME || path.join(os.homedir(), '.local', 'state'));
    return path.join(base, 'Complex Dual Oscillator', 'Workspaces');
}
function configuredRoot(root) {
    const selected = root || process.env.CDO_WORKSPACE_ROOT || defaultRoot();
    if (typeof selected !== 'string' || !path.isAbsolute(selected)) throw new Error('Workspace directory must be absolute.');
    return path.resolve(selected);
}
function validateSessionId(id) {
    if (typeof id !== 'string' || !/^[A-Za-z0-9][A-Za-z0-9._-]{0,95}$/.test(id) || id === '.' || id === '..')
        throw new Error('Invalid workspace session identifier.');
    return id;
}
function inside(base, target) {
    const relative = path.relative(base, target);
    return relative !== '' && !relative.startsWith('..' + path.sep) && relative !== '..' && !path.isAbsolute(relative);
}
function sourceReferencesAvailable(doc, folder) {
    for (const field of ['materials', 'scene_materials_a', 'scene_materials_b']) {
        const state = doc[field];
        if (!state) continue;
        if (!Array.isArray(state.sides) || state.sides.length !== 2) return false;
        for (const side of state.sides) {
            const source = side && side.source;
            if (!source || !Number.isFinite(source.frames) || source.frames < 0) return false;
            if (!source.frames) continue;
            if (typeof source.path !== 'string' || path.isAbsolute(source.path)) return false;
            const resolved = path.resolve(folder, source.path);
            if (!inside(folder, resolved)) return false;
            try {
                if (!fs.lstatSync(resolved).isFile() || !inside(fs.realpathSync(folder), fs.realpathSync(resolved))) return false;
            }
            catch { return false; }
        }
    }
    return true;
}
function inspectCheckpoint(file) {
    try {
        const st = fs.lstatSync(file);
        if (!st.isFile() || st.isSymbolicLink() || st.size < 2 || st.size > MAX_JSON_BYTES) return null;
        const data = JSON.parse(fs.readFileSync(file, 'utf8'));
        if (!data || !data.parameters || !data.workspace || data.workspace.format !== WORKSPACE_FORMAT) return null;
        if (!sourceReferencesAvailable(data, path.dirname(file))) return null;
        const savedAt = data.workspace.savedAt;
        if (typeof savedAt !== 'string' || !Number.isFinite(Date.parse(savedAt))) return null;
        return {path:file, savedAt, timestamp:Date.parse(savedAt), revision:Number(data.workspace.revision)||0, modified:st.mtimeMs};
    } catch { return null; }
}
function listCandidates(root, excludeSession) {
    const result = [];
    let directories;
    try { directories = fs.readdirSync(root, {withFileTypes:true}); }
    catch (e) { if (e.code === 'ENOENT') return result; throw e; }
    for (const entry of directories) {
        if (!entry.isDirectory() || entry.isSymbolicLink() || entry.name === excludeSession || !/^session-[A-Za-z0-9._-]+$/.test(entry.name)) continue;
        const folder = path.join(root, entry.name);
        for (const name of ['autosave-a.json', 'autosave-b.json']) {
            const candidate = inspectCheckpoint(path.join(folder, name));
            if (candidate) result.push(candidate);
        }
    }
    return result.sort((a,b) => b.timestamp-a.timestamp || b.revision-a.revision || b.modified-a.modified || a.path.localeCompare(b.path));
}
function replayPending(root, excludeSession, recoverPending) {
    if (typeof recoverPending !== 'function' || !fs.existsSync(root)) return;
    for (const entry of fs.readdirSync(root, {withFileTypes:true})) {
        if (!entry.isDirectory() || entry.isSymbolicLink() || entry.name===excludeSession || !/^session-[A-Za-z0-9._-]+$/.test(entry.name)) continue;
        const folder=path.join(root,entry.name), pending=[];
        for (const name of fs.readdirSync(folder)) {
            const match=/^\.dualosc-save-([A-Za-z0-9._-]{1,160})\.request\.json$/.exec(name);
            if (!match) continue;
            try {
                const file=path.join(folder,name), st=fs.lstatSync(file);
                if (!st.isFile() || st.isSymbolicLink() || st.size<2 || st.size>MAX_JSON_BYTES) continue;
                const request=JSON.parse(fs.readFileSync(file,'utf8'));
                if (request.format!=='dual-oscillator-save/1' || request.token!==match[1] || typeof request.destination!=='string') continue;
                const destination=path.resolve(request.destination);
                if (path.dirname(destination)!==folder || !/^autosave-[ab]\.json$/.test(path.basename(destination))) continue;
                const workspace=request.document&&request.document.workspace;
                const timestamp=workspace&&typeof workspace.savedAt==='string'?Date.parse(workspace.savedAt):NaN;
                if (!workspace || workspace.format!==WORKSPACE_FORMAT || !Number.isFinite(timestamp)) continue;
                pending.push({file,destination,timestamp,revision:Number(workspace.revision)||0});
            } catch { /* An incomplete request never hides a completed slot. */ }
        }
        // Replay capture order; commit completion order does not identify the latest edit.
        pending.sort((a,b)=>a.timestamp-b.timestamp || a.revision-b.revision);
        for (const item of pending) {
            const complete=inspectCheckpoint(item.destination);
            if (complete && (complete.timestamp>item.timestamp || (complete.timestamp===item.timestamp&&complete.revision>=item.revision))) continue;
            try { recoverPending(item.file); } catch { /* Keep the previous complete checkpoint. */ }
        }
    }
}
function prepareWorkspace(sessionId, rootOverride, recoverPending) {
    const id = validateSessionId(sessionId), root = configuredRoot(rootOverride), folder = 'session-' + id;
    // Discover before creating the new empty session. Startup never rewrites a
    // latest pointer or replaces an earlier completed checkpoint.
    replayPending(root,folder,recoverPending);
    const previous = listCandidates(root, folder)[0] || null;
    fs.mkdirSync(root, {recursive:true, mode:0o700});
    const sessionPath = path.join(root, folder);
    if (!inside(root, sessionPath)) throw new Error('Workspace session escapes its directory.');
    if (fs.existsSync(sessionPath) && fs.lstatSync(sessionPath).isSymbolicLink()) throw new Error('Workspace session may not be a symlink.');
    fs.mkdirSync(sessionPath, {recursive:true, mode:0o700});
    return {sessionPath, previousPath:previous ? previous.path : '', savedAt:previous ? previous.savedAt : ''};
}
module.exports = {prepareWorkspace, listCandidates, inspectCheckpoint, sourceReferencesAvailable, defaultRoot, replayPending, WORKSPACE_FORMAT};
