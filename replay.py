"""Recompute the six-prefix theorem certificate or the complete finite layers."""
if not __debug__:
    raise RuntimeError("Run with Python assertions enabled for exact verification.")

import argparse
import json
from pathlib import Path
from search import audit, layer, panel

ROOT = Path(__file__).resolve().parent


def small_layers():
    def cases():
        for n in range(1,16):
            yield from layer(n)
    return audit(cases(),'every ordered composition of sizes 1 through 15')


def finite():
    specs=[('sizes1-15',small_layers)]
    for n in range(16,21):
        specs.append((f'size{n}',lambda n=n:audit(layer(n),dict(size=n,first=None))))
    specs.append(('mixed',lambda: audit(panel(),'structured and seeded panel, sizes 18 through 40')))
    for name,run in specs:
        actual=run()
        assert json.loads(json.dumps(actual))==json.loads((ROOT/'results'/f'{name}.json').read_text())
        print(name,actual['compositions'],actual['nonzero_slices'],actual['failures'],flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--finite',action='store_true',help='also replay all exhaustive and mixed manifests')
    args=ap.parse_args()
    # The proof script is kept executable as a standalone public verifier.
    import subprocess,sys
    subprocess.run([sys.executable,str(ROOT/'proofs'/'check_family.py')],check=True)
    if args.finite:
        finite()
