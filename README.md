# Pepper Grinder Lid

<img src="images/grinder.jpg" alt="The pepper grinder" width="280">

I have this [coffee / pepper grinder](https://www.amazon.com/dp/B0GWV21L49). It works really well: half a turn to one turn of the crank grinds enough pepper for a whole plate of food, and a couple of turns is enough for a whole pot. It's nothing like the usual pepper grinders that wear you out for a tiny amount of pepper.

It has one major design flaw: the top doesn't stay on. Nothing holds the top cover on, and the grinder is tall and unstable. Bump it and it falls over, the lid and crank fall off, and the peppercorns spill out. After throwing away the peppercorns several times because they got wet or ended up on the floor, I decided to fix it.

This lid clamps onto the grinder body, so the peppercorns stay inside even if you knock it over and the crank falls off.

## Lid

| Top | Underside | Section |
|---|---|---|
| ![Lid top](images/lid_top.png) | ![Lid underside](images/lid_bottom.png) | ![Lid section](images/lid_section.png) |

- **Source:** [`grinder_lid.scad`](grinder_lid.scad) (OpenSCAD; every dimension is a variable at the top)
- **STL:** [`stl/grinder_lid.stl`](stl/grinder_lid.stl), already oriented for printing (top face on the bed, no supports needed)

**How it works.** A split clamp ring fits around the 56 mm grinder body, and a flat 2 mm top covers it. The crank sits in a stepped pocket that hangs below the top: 22.5 mm wide × 5 mm deep, then 12 mm × 6 mm, then a 7 mm hole through the floor for the 5.45 mm hex shaft. The clamp slit runs up the ring and across the top to the centre hole, so the whole lid closes evenly when you tighten it.

**Hardware:** 2 × M3 × 14 or 16 mm socket-head screws and 2 × M3 nuts.

**Printing notes**
- Print it as exported, with the top face down.
- The two ledges inside the crank pocket are small ring-shaped overhangs. They usually bridge fine. If they sag, add supports only inside the pocket.
- The ring has 0.3 mm of clearance (`tol_fit`). The clamp closes that up.

## Motor mount (work in progress)

An electric gearmotor drive to replace the hand crank. The first gearmotor I tried wasn't strong enough, and I have another one to try. Use the lid above for now.

| Assembly | Printed parts | Coupler section |
|---|---|---|
| ![Motor mount assembly](images/motor_mount_assembly.png) | ![Motor mount parts](images/motor_mount_parts.png) | ![Coupler section](images/coupler_section.png) |

- **Source:** [`motor-mount/hex_dflat_motor_mount.scad`](motor-mount/hex_dflat_motor_mount.scad)
- **STLs:** [`motor-mount/stl/`](motor-mount/stl/) (`body.stl`, `plate.stl`, `coupler.stl`)

The design is for a 35.5 mm gearmotor with a 6 mm D-shaft (5 mm across the flat) and M2.5 holes on an 18 × 22 mm pattern. The **body** clamps to the grinder with M3 screws and fully encloses the top. The motor screws to the flat **plate**, which then screws onto the body with 3 × M3 × 12 screws. The **coupler** joins the motor's D-shaft to the grinder's hex shaft, held on by an M2.5 screw into the tapped end of the motor shaft.

## Rebuilding the STLs

```sh
openscad -o stl/grinder_lid.stl grinder_lid.scad
for p in body plate coupler; do
  openscad -o motor-mount/stl/$p.stl -D "part=\"$p\"" motor-mount/hex_dflat_motor_mount.scad
done
```

## License

GNU GPL v3, see [LICENSE](LICENSE).
