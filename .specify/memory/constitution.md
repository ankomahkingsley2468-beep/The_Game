# Ultimate Maths Adventure — Project Constitution

**Status:** Approved project baseline  
**Platform:** Android-first  
**Engine:** Unity 6.7 LTS (exact patch pinned before project creation)  
**Rendering:** Universal Render Pipeline (URP)  
**Architecture:** Modular, offline-first, streamed open world

## 1. Educational purpose is central
The product is an educational adventure and life simulation. Exploration, character progression, missions, simulation and story must reinforce mathematical learning, practical problem-solving, curiosity and positive social participation. Do not turn the project into a conventional quiz app.

## 2. Preserve approved scope
Preserve the previously approved Living World Simulation, Dynamic Story Universe, Virtual Learning and Life Simulation Universe, school/family profiles, curriculum progression, teacher/student dashboards, offline play, and practical story-driven mathematics. Do not silently remove, replace or downgrade approved features.

## 3. Android-first, offline-first
All core installed gameplay must work without internet: launch, local profiles, world exploration, installed regions, missions, mathematics, progression, save/load and learning history. Network features are optional enhancements and must fail gracefully.

## 4. Mobile performance is a product requirement
Target a stable 30 FPS baseline on an agreed minimum Android device and 60 FPS on capable devices, subject to measured results. Profile CPU, GPU, memory, loading, battery and sustained thermal behaviour on real devices. Never claim device compatibility without testing it.

## 5. Modular, maintainable architecture
Keep player, camera, world streaming, NPC simulation, story, missions, mathematics, education, profiles, persistence, UI and platform integration in clearly separated modules. Prefer explicit interfaces, data-driven content and small reviewable changes.

## 6. Mathematical correctness is deterministic
Use validated calculation and answer-checking code as the authority. AI may provide explanations or optional dialogue but must not determine correctness or invent numerical results.

## 7. Safe, age-appropriate game design
Keep the experience suitable for school-age players. Use non-violent exploration, sports, races, rescue/helping, puzzles, construction, community projects and friendly competition. No realistic weapon use or graphic violence. Include accessible controls and appropriate family/teacher controls.

## 8. Persistent and recoverable data
Use versioned save schemas, transactional writes, integrity checks, migration tests and backup/recovery paths. Important mission, learning and world state must survive app restarts and region unloading.

## 9. Quality gates are mandatory
Every feature needs acceptance criteria and relevant tests. A phase is not complete while required tests fail or a known critical defect remains. Distinguish automated tests, editor tests, device tests and unverified assumptions in all reports.

## 10. Asset, licensing and privacy discipline
Track provenance and licenses for code, models, textures, animations, audio, fonts and datasets. Do not ship unlicensed or unclear assets. Minimize student data, protect local records, enforce role permissions and keep secrets out of the client.

## 11. Spec-driven development
Use GitHub Spec Kit artifacts and workflow: constitution → specify → clarify → plan → checklist → tasks → analyze → implement → converge. Repeat implement/converge until the spec is satisfied. Update artifacts when scope changes.

## 12. Master design blueprint is binding
The complete world, engine, programming-language, performance, vehicle, NPC roster/schedules, story, mathematics, UI, persistence, testing and release design is governed by `specs/001-open-world-maths-adventure/MASTER_GAME_DESIGN.md`. Read it before implementation. Its roster and requirements are binding unless the user approves a versioned amendment. Never claim unbuilt or untested features are complete.

## 13. Source-control and release safeguards
Work on feature branches. Do not merge to main, publish a release, or distribute a release APK/AAB without explicit user approval. Never represent a design document, placeholder scene, editor-only prototype or untested build as a complete playable game.

## Governance
This constitution is the governing project baseline. Any amendment must be explicit, reviewed, and recorded with its rationale.
