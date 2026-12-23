#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = ["numpy", "trimesh"]
# ///
"""Split the brick's coloured GLB (from nezha_breakout.py) into one STL per colour, in the
brick's own coordinates: mm, Z up, 0 the brick's bottom, +x the motor end, +y the J side.

    uv run bought/nezha-breakout-v2/src/split.py

Writes ../stl/<component>.stl. The same conversion as cad-cam-models' nezha_parts/build.py.
"""
from pathlib import Path

import numpy as np
import trimesh

HERE = Path(__file__).resolve().parent
NAMES = ["grey", "white", "jack", "jack_dark", "gold", "iic", "j", "m",
         "pcb", "led", "switch", "dot", "usb", "button"]

scene = trimesh.load(HERE / "nezha_breakout_v2.glb")
meshes = {}
for n in NAMES:
    m = scene.geometry[n].copy()
    m.apply_scale(1000)
    v = m.vertices.copy()
    m.vertices = np.c_[v[:, 0], -v[:, 2], v[:, 1]]     # glTF Y up -> Z up, +y the J side
    meshes[n] = m
z0 = min(m.bounds[0][2] for m in meshes.values())
out = HERE.parent / "stl"
out.mkdir(exist_ok=True)
for n, m in meshes.items():
    m.apply_translation([0, 0, -z0])
    m.export(out / f"{n}.stl")
    print(out / f"{n}.stl")
