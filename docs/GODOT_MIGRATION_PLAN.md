# Godot Migration Plan

## Target stack
- Godot 4.8 stable, Standard build; GDScript
- Android first; Mobile renderer baseline and Compatibility fallback after device testing
- glTF 2.0/GLB assets; versioned JSON/Resource content; local saves with backup and migrations

## Architecture
Bootstrap; Player; World/region streaming; NPC identity/schedule/relationships/memory; data-driven Story/Missions; deterministic Maths; Education profiles/curriculum; Life Simulation; Persistence; UI/Accessibility; Platform/Diagnostics.

## Ordered phases
1. Protect Unity branch, audit requirements, record ADR and create Godot branch.
2. Godot project foundation and Android export pipeline.
3. Third-person player, camera and touch controls.
4. First district and an end-to-end maths activity.
5. Profiles, save/resume, backup and recovery.
6. Living World Simulation with 30 canonical NPCs.
7. Dynamic stories and all 45 initial maths levels.
8. Region streaming, broader life simulation, final art/audio and accessibility.
9. Automated QA, Android device testing, profiling and development APK.

## Acceptance gates
Each phase requires source review, automated checks and an honest test record. Editor tests do not prove Android device success. Performance claims require device/build measurements.
