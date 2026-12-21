# Ultimate Maths Adventure

Android-first, offline-first, third-person 3D educational open-world adventure.

## Current engine decision
**Godot 4.8.0 Standard + GDScript**, following approved migration ADR [ADR-001](docs/adr/ADR-001-godot-engine-migration.md).

The Unity foundation remains preserved on `feature/ultimate-maths-adventure-foundation`. Active Godot work is on `feature/ultimate-maths-adventure-godot`. Main is untouched.

## Approved requirements
- Connected Ghana-inspired community with streamed regions.
- Practical mathematics through story-led activities.
- Living World Simulation and Dynamic Story Universe.
- 30 canonical NPC identities, occupations and routines.
- Student, teacher and family profiles.
- Basic 4, Basic 5 and Basic 6: 15 levels each (45 initial levels).
- Offline core gameplay, local saves, backup and recovery.
- Scalable, high-quality 3D art and third-person mobile controls.
- Age-appropriate, non-violent activities.

## Current implementation
The Godot branch now contains a headlessly validated project foundation, touchscreen control prototype, Asempa district greybox, first market maths activity, local profile/save foundation, canonical NPC and curriculum data, world clock, NPC schedule simulation and seven-chapter story/progress foundation.

**This is not yet the complete game and no APK is claimed.** See [Godot implementation status](docs/GODOT_IMPLEMENTATION_STATUS.md) and [migration plan](docs/GODOT_MIGRATION_PLAN.md) for verified work and remaining acceptance gates.

## Build
Use Godot 4.8.0 Standard and matching export templates. Android export requires a configured Android SDK and Java SDK. Follow the official [Godot 4.8 Android export guide](https://docs.godotengine.org/en/4.8/tutorials/export/exporting_for_android.html).

## Safeguards
Keep work on feature branches. Do not merge to main, publish a release, or distribute a release APK without explicit approval.
