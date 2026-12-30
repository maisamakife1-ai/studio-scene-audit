# Studio Scene Audit

**Which part of the map deserves a closer look?** Group a Roblox scene by its top-level children and rank each group separately for six measures. A bright corridor can lead the light count even when a forest has the most parts.

## Run once

1. Open a local place in Studio in Edit mode. Open Output and the Command Bar.
2. Review [audit.luau](audit.luau) and paste the whole file into the Command Bar. Run once. It reads the hierarchy and prints counts without changing instances.
3. To drill down, replace `local root = workspace` with a folder such as `local root = workspace.Map`. Set `limit` to control the number of groups shown per measure.

| Output | What counts |
| --- | --- |
| parts | BaseParts including MeshParts |
| unanchored | Parts that are not anchored, moving or not |
| meshes | MeshPart instances, regardless of triangle count |
| lights | Enabled lights |
| shadows | Enabled lights with shadows enabled |
| rate | Sum of enabled emitter rates in particles per second |

Totals include all groups. Rankings omit zeros. Siblings with identical names can print identical paths. A full scan allocates descendant lists, so start with a smaller folder in large scenes.

## Reproduce a result

In a blank place create a folder named Test with two anchored Parts. Give each a PointLight. Enable shadows on one and disable the other light. Add a ParticleEmitter with Rate 15 to one part. Set the root to workspace.Test.

Expect 2 parts, 0 unanchored, 0 meshes, 1 light, 1 shadow and rate 15. Disable the emitter and rerun. Only rate should fall to 0. Then uncheck Anchored on one part and rerun without pressing Play. Expect 2 parts and 1 unanchored.

## Interpreting the results

A high count is a lead for investigation. Visibility, streaming, lifetime, burst emission and device performance all affect runtime cost. Compare frame times in Studio's MicroProfiler along the same camera route before and after changing one thing. Avoid deleting content based on counts alone.

Contributions welcome. Include a minimal hierarchy with expected and observed counts. Please omit proprietary places and assets.
