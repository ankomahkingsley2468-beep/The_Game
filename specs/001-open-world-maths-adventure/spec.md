# Feature Specification: Ultimate Maths Adventure — Open-World Android Game

**Feature branch:** `feature/ultimate-maths-adventure-foundation`  
**Status:** Approved scope and detailed design baseline; implementation not yet started  
**Date:** 2026-12-21

## 1. Governing design

The detailed implementation canon is `MASTER_GAME_DESIGN.md`. It governs the engine/toolchain, Asempa District map, canonical 30-NPC roster and schedules, vehicle rules, simulation tiers, story chapters, curriculum structure, visual production, architecture, performance budgets, tests and release gates. In a conflict, preserve the user's approved scope and record an ADR before changing the master design.

## 2. Summary

Build a polished, photorealistic-direction, third-person open-world educational adventure for Android using Unity 6.7 LTS and URP. Players explore an African-inspired living world, meet characters, take part in everyday activities and story missions, and learn mathematics through practical challenges. Core play must be offline-first.

The game is not a GTA/Call of Duty clone. It takes the broad exploration, character movement, mission structure and cinematic presentation of large 3D adventures, while remaining age-appropriate and education-led: no realistic weapon combat or graphic violence.

## 3. Users and profiles

- **Student:** creates/customizes a character, explores, completes missions, learns, retries challenges and tracks progress.
- **Teacher:** creates/manages classes, issues classroom codes, assigns activities, reviews progress and exports reports.
- **Family/parent:** manages permitted learner profiles and views approved progress and achievements.
- **School:** organizes teachers/classes and accesses authorized aggregate learning reports.

Local profiles must be usable offline. Authentication/synchronization, if added, must not block local play.

## 4. Core player experience

- Third-person camera and responsive Android touch controls.
- Walk, run/sprint, jump, interact, talk, collect and use appropriate objects.
- Character customization, inventory, map, mission journal and accessibility/settings.
- Clear onboarding and tutorial.
- Pause/resume, safe quit and autosave.

## 5. World and regions

The world is an expandable African-inspired region with connected, streamed areas such as residential communities, school campus, marketplace, farms, business district, construction area, sports grounds, nature reserve and transport hub.

Requirements:
- Player can explore unlocked areas without forced quiz screens.
- Region loading/unloading is asynchronous and memory-aware.
- Region boundaries, transitions and loading failures are handled gracefully.
- Important world changes persist across sessions.
- Initial release must use a deliberately scoped, polished region rather than claiming an enormous seamless world before it exists.

## 6. Living World Simulation

NPCs have authored identities, roles, schedules, navigation, dialogue, relationships and selected memory of significant player actions. World simulation includes day/night, weather, businesses, community events and economic activities.

Simulation tiers:
- Nearby: full interaction and detailed behaviour.
- Mid-range: simplified schedules and movement.
- Distant/unloaded: low-cost scheduled state updates and persisted state.

NPC routines must be deterministic enough to test and must not require an online LLM.

## 7. Dynamic Story Universe

Support a coherent main story, optional side missions, character/community stories, player choices, consequences, mission prerequisites, rewards and multiple outcomes where designed. All progression is data-driven and saved. Optional AI dialogue must be bounded, age-appropriate, offline-fallback capable and never required to complete the campaign.

## 8. Mathematics and curriculum

Initial curriculum covers Basic 4, Basic 5 and Basic 6, with 15 levels per class (45 initial levels). Architecture must permit later classes and curriculum updates.

Practical learning contexts include:
- Shopping, money, discounts and budgeting.
- Business costs, revenue, profit and loss.
- Farming, area, perimeter, volume and yield.
- Construction, geometry and measurement.
- Transport, distance, speed, time and timetables.
- Sports scores, statistics and probability.
- Cooking, fractions, ratios and proportions.
- Community projects and data interpretation.

Each level contains objectives, topic, difficulty, mission/activity, question data, validated answer logic, hints, retries, explanation, assessment and reward. All numeric correctness is deterministic and unit-tested. Content must be curriculum-reviewed before release.

## 9. Education dashboards

Student dashboard: class/profile, level progress, topic mastery, achievements and learning history.

Teacher dashboard: class management, classroom codes, assignments, completion status, assessment summaries and downloadable reports.

Family dashboard: permitted learner progress and achievements.

Enforce role-based access and protect learner data. Offline records queue for optional sync without loss or duplication.

## 10. Offline-first and persistence

Without internet, a player can launch, use a local profile, explore installed regions, complete installed missions and curriculum, save/load, and review learning history. Store world state, mission state, inventory, relationships, profile and learning records locally.

Persistence must provide schema versions, transactional writes, integrity validation, migrations, backup/restore and recovery from interrupted writes. Network errors must not corrupt local progress.

## 11. Visual and audio direction

Target photorealistic visual quality within Android constraints:
- URP; physically based materials; high-quality but optimized environment/character assets.
- Baked lighting where suitable, selective real-time lighting, LOD, occlusion culling, texture compression/streaming and pooled effects.
- Scalable graphics presets: Performance, Balanced and High; device-safe defaults.
- Cinematic but readable third-person camera, animation blending and spatial audio.
- Clear UI with large touch targets and adjustable audio/subtitle options.

Do not promise console/PC-equivalent fidelity on every phone. Actual visual quality and frame rate must be measured on named test devices.

## 12. Performance and device targets

Initial target: stable 30 FPS on a declared minimum supported Android device; 60 FPS on devices that can sustain it. Establish minimum OS, RAM, GPU and storage requirements after a representative-device survey and profiling.

Measure cold/warm start, region transitions, frame-time percentiles, memory peak, thermal behaviour, battery use and touch-to-display latency. Test sustained play, not only idle scenes. Reduce quality gracefully under memory/thermal pressure.

## 13. Safety, accessibility and age suitability

Keep gameplay age-appropriate and non-violent. Use helpful community missions, sports, exploration, puzzles, construction, environmental stewardship and friendly competition. Provide control sensitivity, remappable/adjustable touch layout where practical, subtitles, readable text, colour-aware feedback and pause options. Student data must be minimized and protected.

## 14. Content and licensing

Maintain an asset register with source, creator, license, attribution obligations and modification notes for every external asset. Prefer original or clearly licensed models, textures, audio, fonts and animations. No placeholder or unlicensed asset may be represented as final production content.

## 15. Acceptance criteria

A release candidate is acceptable only when:
1. It installs and launches on declared supported Android devices.
2. Player movement, camera and touch controls work reliably.
3. The initial world region loads, streams and unloads without blocking or data loss.
4. At least one end-to-end story mission works and resumes after restart.
5. At least one practical mathematics mission is completed with verified answer checking and recorded learning progress.
6. NPC interaction and at least one scheduled behaviour work offline.
7. Local profile, save/load, backup and recovery tests pass.
8. Core gameplay is demonstrably offline.
9. Graphics settings and performance profiling are implemented.
10. Automated tests pass and device-test evidence is recorded.
11. No critical/high-severity defects remain open.
12. All shipped assets have verified licensing/provenance.

## 16. Out of scope for the first vertical slice

- A continent-sized world or unlimited seamless map.
- Multiplayer or always-online services.
- Generative AI required for core NPC behaviour or math correctness.
- Console/PC release.
- Claims of 60 FPS on every Android device.
- Release publishing before explicit approval.

## 17. Key risks

- Photorealistic assets can exceed mobile memory/storage budgets.
- Open-world streaming and NPC persistence can create data-loss or performance defects.
- A 45-level curriculum requires content authoring and subject review, not just code.
- Unity editor/build tooling and physical Android devices are required for genuine validation.
- Third-party asset licensing can constrain commercial distribution.

Mitigate with a vertical slice, measured budgets, automated tests, asset provenance, and progressive region/content expansion.
