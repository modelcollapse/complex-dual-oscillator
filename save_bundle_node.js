'use strict';
// Node and max-api ship with Max. This worker never invokes a shell.
const max = require('max-api');
const store = require('./save_bundle_store.cjs');
max.addHandler('commit', request => {
    let token = '';
    try {
        // Extract token for useful failure callbacks even when a WAV is missing.
        const fs = require('fs'), requestPath = store.nativePath(String(request));
        const match = require('path').basename(requestPath).match(/^\.dualosc-save-([A-Za-z0-9_-]{1,160})\.request\.json$/);
        if (match) token = match[1];
        if (fs.statSync(requestPath).size > 67108864) throw Error('Save request exceeds 64 MB');
        const raw = fs.readFileSync(requestPath, 'utf8');
        if (String(JSON.parse(raw).token || '') !== token) throw Error('Save request token mismatch');
        const result = store.commitBundle(String(request));
        max.outlet('saved', result.token, JSON.stringify(result.paths));
    } catch (error) { max.outlet('failed', token, String(error.message || error)); }
});
max.addHandler('workspace_prepare', (sessionId, replyBus, recoveryRoot) => {
    try {
        const result = require('./workspace_paths.cjs').prepareWorkspace(String(sessionId), recoveryRoot ? String(recoveryRoot) : undefined, store.commitBundle);
        max.outlet('workspace_ready', String(replyBus), result.sessionPath, result.previousPath || '', result.savedAt || '');
    } catch (error) { max.outlet('workspace_failed', String(replyBus), String(error.message || error)); }
});
max.outlet('ready');
