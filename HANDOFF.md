# Handoff — Chord Mojo 2 under-desk hanging dock

**For:** GPT Sol, or whoever picks this up next
**Repo:** `/Users/ozairkhan/code-repos/chord-mojo2-desk-dock/`
**Status:** design is sound and printed once. It did not fit, the reason is fully
understood, and the fix is three numbers. Nothing is mysterious anymore.

---

## 0. 🔴 Read this before you touch anything

### 0.1 The three-line fix that has not been applied yet
The `.scad` deliberately carries the **as-printed** device dimensions, which are wrong:

```
dac_x = 77.82;   dac_y = 57.21;   dac_z = 17.98;    // as-printed, WRONG
dac_x = 83.0;    dac_y = 61.9;    dac_z = 21.5;     // correct
```

They are left wrong on purpose so the file is a faithful record of the physical part in
the user's hand. **Apply the fix when the user says to reprint, not before.** Everything
downstream is parametric, so it is genuinely just those three lines. Predicted result
(dry-run verified): outer **90 × 68.9 × 27.5 mm**, pocket **62.9 wide × 22.0 clear**,
finger channel 35.9 mm.

### 0.2 Something has been reverting this directory
Three times — **21:56, 22:08:47, 22:16:46** — the whole folder was silently rolled back
to an older snapshot: `.scad` replaced, new files (`build.sh`, `HANDOFF.md`) deleted,
renders swapped for an older set, files sometimes left read-only (mode 444).

Partly this was the **OpenSCAD GUI**: its editor holds the file in memory and writes
that buffer back to disk on F5/F6, silently clobbering external edits. The user has now
closed OpenSCAD. But the 22:16 event happened after that, so **there may be a second
cause still running** — a file-sync client, or another agent session working the same
folder. If your edits vanish, this is why. Check `git status` before and after.

**Commit early and often.** Git already saved this project once:
commit `82ebc6e` held the good geometry when disk and `HEAD` had both been clobbered,
and `git checkout 82ebc6e -- "Chord Mojo 2 hanging mount.scad"` recovered it instantly.

### 0.3 Do not redesign the volume-ball cutout without a picture
See §6.3. Two blind attempts, two regressions. The user has the printed part in hand and
says the current shape is the better one.

---

## 1. What this is

A 3D-printable dock that mounts to the **underside of a desk** (wood veneer, 3M Command
strips) and holds a **Chord Mojo 2** DAC.

Hard constraints, all from the user:

- **Explicitly NOT a friction fit.** No squeezing, no snap-fit, nothing that could mar
  the case. The DAC rests on two ledges under gravity and **slides in lengthways** like
  a drawer. They dock/undock often and take it out of the house.
- **Cables stay plugged in** during normal desk use (aux, micro-USB power, USB-C data);
  they only come out when the DAC leaves the house. **Nothing may be blind-mated** —
  every plug goes in and out by hand.
- **Both ends stay open** for cable routing. Never add end caps.
- The user is not a CAD person (bounced off FreeCAD). The point of OpenSCAD is that an
  agent edits code and hands back an STL. **They vet changes by opening the STL, not
  OpenSCAD.** Always export the STL.
- **Printer iteration is slow and expensive for them.** Minimise reprints.

---

## 2. Measurements — all of them

### 2.1 The device (this is the whole story of the failed print)

| | v1 as-printed (WRONG) | **Correct** | Chord published spec | reference case cavity |
|---|---|---|---|---|
| Length X (aux → power/data) | 77.82 | **83.0** | 83 | — |
| Width Y | 57.21 | **61.9** | 62 | ~63.0 |
| Height Z (incl. rubber feet) | 17.98 | **21.5** | 22 | 23.0 |

The first caliper set read 3.5–5 mm undersized. The recalibrated numbers are confirmed
**twice over**: Chord's published spec, and the reference case's measured internal
cavity. Under the old numbers that case looked inexplicably 5 mm oversized, and that got
rationalised away as "a loose/padded case" — it was the missed warning sign.

Ports: **aux/headphone on the X=0 end**, **micro-USB power + USB-C data on the X=83
end**. The power/data end is the **home / stopper end** (user-confirmed).

Volume balls: on the top face near one long edge, at roughly **X 21.0** and **X 60.32**
from the aux end. ⚠️ **These came off the same mis-calibrated calipers.** Scaling by
83/77.82 gives ~22.4 and ~64.3. The current opening is wide enough (53.3 mm) to cover
both, so it is not urgent — but two fresh readings would let it be tightened, which buys
back shielding. **Never measured at all:** the balls' offset from the long edge in the
depth direction. The current cutout removes wall + ledge fully across its span so it
does not depend on that, which is a good reason to keep that approach.

### 2.2 The v1 print, measured (recalibrated)

| | designed | printed | error |
|---|---|---|---|
| clear height | 18.38 | 18.20 | **−0.18 mm** |
| clear width *(at the flared mouth, 61.21)* | 61.21 | 61.00 | **−0.21 mm** |
| pocket length | 80.82 | ~80.0 | **−0.82 mm** |

**The printer was accurate to within a few tenths.** It reproduced the design faithfully;
the design was built from wrong numbers. It then failed in all three axes at once
(−3.0 length, −0.9 width, −3.3 height against the real DAC), which no clearance tuning
would ever have fixed.

⚠️ **Measure width at least 15 mm in from the open end.** There is a deliberate entry
flare (`entry_flare = 1.5`/side over `entry_len = 8`), so the mouth is 3 mm wider than
the pocket. An early reading of "60.28 / 61.0" looked like a +2.8 mm error and sent the
diagnosis down a rabbit hole; it was just the flare, and it matches to 0.21 mm.

### 2.3 What we learned about the printing itself

- **A discarded theory, so you don't re-run it:** the first diagnosis was "ledge droop
  ate the pocket height" — the ledges are deep shelves whose top face points *downward*
  in the printer. Plausible, and the reason `clr_z` deserves to be the most generous
  clearance, but measurement showed only −0.18 mm. **It was not the cause.** Do not
  reopen it.
- Wall count / perimeters do **not** move a wall's inner face on their own; the slicer
  packs perimeters inside the modelled surface. Over-extrusion can push surplus into the
  cavity, but that is tenths, not millimetres. 3 walls is plenty here.
- First-layer squish / elephant's foot only affects the backplate outline, which sits on
  the bed. It never touches the pocket. Rule it out.
- **The lesson worth keeping:** when a purpose-built commercial part disagrees with your
  measurements by a consistent margin, suspect the measurements.

---

## 3. Current file state — the fingerprint

The `.scad` is the **as-printed configuration, restored verbatim**. Verify with:

```
outer 84.82 × 64.21 × 23.88 mm | pocket 58.21 × 18.38
485 vertices / 970 facets, manifold, genus 1
lip_depth 13.5 | button_open_h 7.0 | button_open_margin 7.0
plate_notch_depth 12.5 | plate_corner_r 4.0 | clr_y 0.50 | clr_z 0.40
```

**A file showing `lip_depth 5.0`, or `plate_notch_depth 5.0`, or a full-height ball
cutout, is the wrong lineage.** That variant has appeared repeatedly (it is in commits
`879c537` and `225e888`, under confident-sounding messages). The user identified it
immediately as "rails way too short."

---

## 4. Orientation — read before touching geometry

**The Mojo 2 is mounted UPSIDE DOWN**, rotated 180° about the long (X) axis, so the
volume balls face the floor and can be thumbed from below. An early version of this work
got that backwards; don't repeat it.

- `+X` = long axis. `x=0` = aux end, `x=dac_x` = power/data end.
- `+Z` = **up, toward the desk.** Backplate is at the top.
- Home position is always `x = 0 .. dac_x`, which is what makes ball X positions usable
  as literal numbers.

The flip maps `(x, y, z) → (x, −y, −z)`:
- **X unchanged** → ball X positions stay valid as-is.
- Button **face**: max Z → **min Z** (faces the floor, exposed).
- Button **edge**: max Y → **min Y**.

⇒ **The button side is the `y = 0` rail.** It gets the scallop. The `y = pocket_y` rail
keeps a fully continuous ledge.

Same flip explains two more things: the backplate lies against the DAC's feet face and
never faces the buttons (so no cutouts there), and the cable window's solid **sill sits
at low Z** because on the reference case the connectors clear the band nearest the
device's *top* face.

---

## 5. Reference case data (measured off the mesh, not eyeballed)

`/Users/ozairkhan/Downloads/mojo2保护壳.stl` — a commercial Mojo 2 case. Shape reference
only. Numbers below were extracted by rasterising its faces.

**Volume-ball scallop** (side wall at y=77; wall spans X 8.8–81.2, Z 6.25–27.75):
one wide, **shallow** opening spanning both balls — 52.4 mm wide at the mouth, cut only
**6.35 mm** down from the top edge (~30% of wall height), narrowing to 44.4 mm, **r≈4 mm**
corners. It keeps a solid skirt around the device rather than leaving it exposed. It
wraps onto the top face too, ~12.5 mm deep.

**Port cluster** (end wall at x=84; wall spans Y 11.8–74.2, Z 6.25–27.75):
**44 mm wide × ~15 mm tall**, **r≈3 mm** top corners, running off the bottom edge.
Offset hard toward the non-button side — **15.4 mm** of wall on the button side vs
**3.0 mm** on the far side. That asymmetry is why `stop_margin_button` (10.0) and
`stop_margin_far` (2.5) are lopsided.

**The port cutout is not flat on one face** — it turns the corner and takes a
**21.4 mm wide × 5.0 mm deep** bite out of the adjacent face. On the reference that face
is the device underside; after our flip **it is our backplate**, which is what
`plate_port_notch()` is for. User asked for it 2.5× deeper → `plate_notch_depth = 12.5`,
reaching ~8.5 mm back over the DAC to give the USB-C plug and cable a real run-out.

Cavity, for cross-checking device dims: **z 5.52–28.52 = 23.0 tall**, y ≈ 11–74 = **~63
wide**.

---

## 6. Design decisions — don't undo these by accident

**6.1 Rails.** Two rails parallel to X: vertical wall for lateral containment, plus a
horizontal **ledge** the DAC rests on. Gravity does the holding.

**6.2 Ledge depth `lip_depth = 13.5`.** The user asked for these progressively deeper
(2.5 → 9 → 13.5) for confident support. Constraint: the clear finger channel between the
two ledges must stay wide enough to run a finger through and drag the DAC out — echoed
on every build. Keep it above ~25 mm. At 13.5 it is 31.2 mm. **Needs supports to print.**

**6.3 Volume-ball scallop — the open request.** Currently a shallow scallop, 53.3 mm
wide × 7 mm up from the rail's exposed bottom edge, r4 corners, removing wall + ledge
across its span. Leaving the ledge would put a 13.5 mm roof under a downward-facing
button, so full removal is deliberate.

The user wants the **loop closed** — the scallop's rounded ends currently run off the
rail's bottom edge. Two attempts, both reverted:
- added a strip along the bottom of the **vertical wall**, closing it into a stadium →
  *"wrong end of the railing"*;
- moved the window into the **ledge** and filled the vertical wall solid → *"you filled
  in the entire wall when you weren't supposed to"*, a straight regression.

**Which edge closes it was never established.** The blocker is that the agent could not
see the user's photo. **Get a picture, a sketch, or a very explicit verbal description
before attempting a third time.**

**6.4 Home end.** Not corner tabs — a full-width slab with a rounded cable window. The
remaining low **sill** (`stop_sill_h = 6.5`) is the actual stop: full width, ties the
rails together, and sits in the band the reference shows no connector reaches.

**6.5 Square corners.** The user asked for `plate_corner_r = 0` to match the crisp
corners everywhere else. **This is currently 4.0** because the as-printed file had it
rounded and faithfulness won. Apply the 0 when doing the next real revision.

---

## 7. Files and commands

| Path | What |
|---|---|
| `Chord Mojo 2 hanging mount.scad` | the model, single source of truth |
| `Chord Mojo 2 hanging mount.stl` | current export — **how the user vets changes** |
| `build.sh` | regenerates STL + all renders in one step |
| `renders/` | preview PNGs |
| `/Users/ozairkhan/Downloads/mojo2保护壳.stl` | reference case (shape only) |

```bash
cd "/Users/ozairkhan/code-repos/chord-mojo2-desk-dock"
./build.sh                 # STL + all renders. Run after EVERY change.
git status                 # check nothing was clobbered
```

OpenSCAD CLI: `/opt/homebrew/bin/openscad`. Camera is the 7-number gimbal form
`tx,ty,tz,rotx,roty,rotz,dist`; with `--autocenter --viewall` only the three rotations
matter. `rotx≈58` looks down from above, `rotx≈124` looks up from below — which is how
the user actually sees this part.

Note `--render` drops the `%` ghost-DAC preview; use preview mode for that view
(`build.sh` already handles this).

`gh` is authenticated on this machine. No GitHub remote has been created yet — the user
should pick name and visibility.

---

## 8. Next actions, in order

1. **Get the ball cutout clarified with a picture** (§6.3). Blocked on visual input.
2. **Apply the three-line dimension fix** (§0.1) when the user is ready to reprint, and
   set `plate_corner_r = 0` at the same time (§6.5).
3. **Re-measure the two ball X positions** (§2.1) — the largest remaining unknown, and
   tightening the opening buys back shielding.
4. **Consider a fit gauge before any full reprint.** A previous session had one: three
   ~18 mm coupons of the rail cross-section at 0.0 / 0.5 / 1.0 mm extra clearance,
   labelled, ~20 minutes to print. It was lost in a revert but is trivial to rebuild, and
   the part is now 90 × 69 × 28 mm, so a wasted full print is expensive.
5. **Identify what keeps reverting the folder** (§0.2) before doing sustained work.
