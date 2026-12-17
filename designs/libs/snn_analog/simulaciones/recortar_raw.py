#!/usr/bin/env python3
"""Recorta un .raw binario de ngspice: conserva solo las variables pedidas
(y 'time') y opcionalmente toma 1 de cada N puntos. Guarda un .raw más chico.
Uso: python3 recortar_raw.py grande.raw chico.raw "n1,n2,n3,n4,x1.vw11" [N]
Los nombres se buscan por coincidencia parcial (sin distinguir mayúsculas)."""
import sys
import numpy as np

src, dst, pat = sys.argv[1], sys.argv[2], [p.strip().lower() for p in sys.argv[3].split(",")]
step = int(sys.argv[4]) if len(sys.argv) > 4 else 1

d = open(src, "rb").read()
k = d.index(b"Binary:\n")
h = d[:k].decode("latin1").splitlines()
nv = int(next(l for l in h if l.startswith("No. Variables")).split(":")[1])
npt = int(next(l for l in h if l.startswith("No. Points")).split(":")[1])
j = h.index("Variables:")
rows = [h[j + 1 + i].split("\t") for i in range(nv)]
a = np.frombuffer(d[k + 8:], "<f8", count=nv * npt).reshape(npt, nv)

keep = [0] + [i for i in range(1, nv) if any(p in rows[i][2].lower() for p in pat)]
sub = np.ascontiguousarray(a[::step][:, keep])
print("Variables conservadas:", [rows[i][2] for i in keep])

out = [l for l in h[:j] if not l.startswith(("No. Variables", "No. Points"))]
out += [f"No. Variables: {len(keep)}", f"No. Points: {sub.shape[0]}", "Variables:"]
out += [f"\t{n}\t{rows[i][2]}\t{rows[i][3]}" for n, i in enumerate(keep)]
with open(dst, "wb") as f:
    f.write(("\n".join(out) + "\nBinary:\n").encode("latin1"))
    f.write(sub.astype("<f8").tobytes())
print("Guardado:", dst, sub.shape)
