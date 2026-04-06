# Manual RC Design Review

## Main issues found in the original prototype

1. The preview wheels and placeholder electronics are visual-only in the OpenSCAD preview scene. They are not part of the printable chassis STL/STEP exports.
2. The original chassis is built around an autonomous sensor stack (QTR-8RC and VL53L0X). For a manual-controller bot, that front packaging costs useful space and adds unnecessary complexity and mass.
3. The drive axle is too close to the middle of the chassis for a push-focused RC bot. That wastes rear length and reduces the front attack leverage available from the wedge.
4. The wheel windows are larger than ideal, so the wheel sidewalls are more exposed than necessary.
5. The estimated assembled mass is well below the class ceiling. That is not automatically bad, but with TT motors it means the robot must place its limited mass very carefully instead of using a large empty shell.
6. The original motor retention still depends too much on straps. The geometry should do more of the retention work.
7. The front wedge is directionally correct, but the attack module can be denser and lower for a manual push-bot.

## What was changed in the RC v2 script

- chassis shortened and narrowed to make the package denser
- base thickened slightly for stiffness
- wedge made longer and lower, with a smaller nominal nose height
- motor axle shifted rearward to improve attack reach
- wheel windows reduced to lower wheel exposure
- battery moved nearer the front half while boards moved rearward
- autonomous front sensor shelves and cutouts removed
- front ballast bays moved inward/forward to keep the nose module dense

## File to use

`src/sumobot_chassis_manual_rc_v2.py`
