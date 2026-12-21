# Ultimate Maths Adventure

Android-first, offline-first, third-person open-world educational adventure.

## Current engine decision
**Godot 4.8 stable + GDScript**, following approved migration ADR [ADR-001](docs/adr/ADR-001-godot-engine-migration.md).

The Unity foundation remains preserved on `feature/ultimate-maths-adventure-foundation`. Active Godot work is on `feature/ultimate-maths-adventure-godot`. Main is untouched.

## Approved requirements
- Connected, streamed Ghana-inspired community.
- Practical mathematics through story-led activities.
- Living World Simulation and Dynamic Story Universe.
- 30 authored NPC identities, occupations and routines.
- School, family, student and teacher profiles.
- Basic 4, Basic 5 and Basic 6: 15 levels each (45 initial levels).
- Offline core gameplay, local saves, backup and recovery.
- Realistic-looking scalable 3D art and third-person mobile controls.
- Age-appropriate, non-violent activities.
- Target 30 FPS on an agreed minimum Android device and 60 FPS on capable devices, subject to measurement.

## Implementation status
Godot project foundation and initial scripts/scenes have been committed. They are **not yet validated by the Godot editor or Android export**. No playable or verified APK is claimed. See [migration plan](docs/GODOT_MIGRATION_PLAN.md).

## Build
Install Godot 4.8 Standard and matching export templates. Configure Android SDK/JDK and Android export settings using the official Godot Android export guide.

## Safeguards
Keep work on feature branches. Do not merge to main, publish a release, or distribute a release APK without explicit approval.
