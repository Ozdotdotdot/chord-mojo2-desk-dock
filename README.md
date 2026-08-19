# Chord Mojo 2 Desk Dock

An under-desk, slide-in dock for the Chord Mojo 2 DAC, designed in OpenSCAD. The Mojo mounts upside down for access to the volume controls, with a cable window at the power/data end and a flat backplate for adhesive mounting strips.

![Dock render](renders/1_iso_top.png)

The printable model is [`Chord Mojo 2 hanging mount.stl`](Chord%20Mojo%202%20hanging%20mount.stl). To customize it, edit the matching `.scad` file and rebuild the STL and preview images with:

```sh
./build.sh
```

OpenSCAD is required; the build script currently expects it at `/opt/homebrew/bin/openscad`.

Recommended print settings: PETG or PLA, 0.2 mm layers, three perimeters, at least 25% infill, and supports enabled. Print with the backplate flat on the bed.
