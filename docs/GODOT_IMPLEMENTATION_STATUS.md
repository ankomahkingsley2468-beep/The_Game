# Godot implementation status

**Snapshot date:** 2026-12-21  
**Active branch:** `feature/ultimate-maths-adventure-godot`  
**Engine:** Godot 4.8.0 Standard, GDScript  
**Release status:** Not release-ready. No APK is claimed.

## Verified in GitHub Actions
- Godot project imports headlessly.
- Maths validator smoke tests pass.
- Canonical 30-NPC roster loads and its IDs are unique.
- 45 initial Basic 4–6 level records load with 15 per grade.
- NPC schedule time parsing tests pass.
- Seven story chapters load and validate.
- The main game scene boots headlessly.
- Profile validation and local profile persistence tests pass.

See the branch's GitHub Actions history for individual run evidence.

## Implemented source foundations
- Godot project configuration and initial 3D scene.
- Player capsule, third-person camera rig and keyboard movement.
- On-screen movement, run and jump buttons; camera drag area.
- Asempa District greybox landmarks: school, market, Welcome Square, Help Centre, Builders' Yard, sports park, farm, transport junction and residential area.
- First market arithmetic activity with deterministic answer checking.
- Local profile setup for student, teacher and family roles.
- Local role/progress summary panel.
- Versioned local JSON save with backup and fallback recovery path.
- World clock and time-driven NPC schedule location simulation.
- Canonical 30-character Asempa NPC data.
- Seven-chapter Asempa Community Project story catalog and mission-progress persistence foundation.
- 45 practical maths level records, all marked draft pending curriculum review.

## Not yet implemented or not yet proven
- Final photorealistic environments, character models, rigs, animations, sound and licensed assets.
- Fully explorable connected district, navmesh/pathfinding, NPC physical movement, interactions, dialogue, relationships, memory and live events.
- Full mission gameplay, branching consequences, journal and all story interactions.
- Complete curriculum validation/review, question variation, hints, mastery tracking and 45 playable missions.
- Full teacher/family dashboards, class management, assignments, permissions and reports.
- Region streaming and robust save interruption/restore testing on Android.
- Graphics presets, adaptive quality, performance profiling and device matrix.
- Android export configuration, export templates/SDK wiring, APK build, installation and physical-device testing.

## Phase gates
The current work is a progressing playable foundation, not a finished game. A headless CI pass proves project import and scripted checks only; it does not prove touch behaviour on a phone, visual quality, offline resilience, performance, Android export or release readiness.
