#!/usr/bin/env python3
"""Check the sync-to-count equations with known native-style ramp sequences."""
from pathlib import Path
import hashlib,json
import numpy as np
from verify_sample_spectral import Ref
ROOT=Path(__file__).resolve().parents[1]
code=(ROOT/'recording_counter.genexpr').read_text()
checks=[]
for sr in [44100,48000,96000]:
    ref=Ref(code,2,8,sr)
    x=np.zeros((1000,2));x[:,0]=np.arange(1000)/(sr*10)
    y=ref.render(x)
    assert y[-1,0]==1000 and y[-1,6]==1
    oldclock=y[-1,5]
    pause=ref.render(np.zeros((256,2)))
    assert pause[-1,0]==1000 and pause[-1,6]==1 and pause[-1,5]==oldclock+256
    x=np.zeros((500,2));x[:,0]=np.arange(500)/(sr*10);x[:,1]=np.arange(500)/(sr*10)
    y=ref.render(x)
    assert y[-1,0]==500 and y[-1,1]==500 and y[-1,6]==2 and y[-1,7]==1
    y=ref.render(np.ones((1,2)))
    assert y[0,0]==sr*10 and y[0,1]==sr*10
    checks.append({'sample_rate':sr,'passed':True,'checks':['sync ramp count','held stop count','independent epochs','live clock','ten-second cap']})
(ROOT/'verification_recording_counter.json').write_text(json.dumps({'scope':'Same-source Gen equations in C++; native record~ ramp endpoint convention remains a host check','source_sha256':hashlib.sha256(code.encode()).hexdigest(),'checks':checks},indent=2)+'\n')
print(json.dumps({'recording_counter_rates':len(checks),'passed':True}))
