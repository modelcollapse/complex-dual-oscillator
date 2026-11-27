"""Copy the editable ES5 materials implementation into the runnable Max package."""
from pathlib import Path
root = Path(__file__).resolve().parents[1]
source = root / 'source/materials_body.js'
(root / 'oscillator_materials_v061.js').write_text(source.read_text())
print('Built oscillator_materials_v061.js')
