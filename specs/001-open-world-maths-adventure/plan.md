# Implementation Plan: Ultimate Maths Adventure

## 1. Governing design source

Read `MASTER_GAME_DESIGN.md` before implementation. It is the binding detailed design for the first district, 30 named NPCs and schedules, transport, story chapters, curriculum, architecture, graphics, performance and test/release gates. Changes require an approved ADR.

## 2. Technical context

- Platform: Android-first.
- Engine: Unity 6.7 LTS (pin exact verified editor version 6000.6.12f1 (changeset ab2f669eaf9f) before project creation).
- Rendering: Universal Render Pipeline.
- Language: C#.
- Art authoring: Blender plus properly licensed/original assets.
- Input: Unity Input System.
- Camera: Cinemachine, version pinned to a Unity-6-compatible release.
- Content delivery: Addressables with local groups for all core content.
- World: additive scene/region streaming with explicit memory budgets.
- Persistence: SQLite via a reviewed, Unity-compatible package OR a small versioned local persistence layer; select after package compatibility and IL2CPP/Android validation.
- Testing: Unity Test Framework (EditMode/PlayMode), Android build smoke tests and physical-device profiling.
- Source control: GitHub feature branches; no direct main changes.

## 3. Architectural boundaries

1. **Bootstrap/Core:** app lifecycle, service registration, configuration, event contracts.
2. **Player:** input abstraction, character motor, camera, animation, interaction and inventory.
3. **World:** region catalog, streaming coordinator, spawn points, navigation, environment and weather.
4. **NPC:** authored identity, schedule, finite-state/utility behaviour, dialogue, relationship and memory records.
5. **Story/Missions:** data-driven quests, objective state machine, prerequisites, branching choices and rewards.
6. **Maths:** typed question models, deterministic generators, answer validators, units/rounding rules and explanation metadata.
7. **Education:** curriculum catalog, level progression, assessments and role-specific dashboards.
8. **Simulation:** business, farming, transport, community events and time progression.
9. **Persistence:** repositories, schema migrations, transactional writes, backup/restore and integrity checks.
10. **UI/Accessibility:** menus, HUD, map, journal, touch layout, subtitles and settings.
11. **Platform/Diagnostics:** Android lifecycle, memory/thermal signals, logging, profiling markers and crash-safe save.

Dependencies point inward through interfaces; gameplay modules must not directly depend on UI scene objects or remote services.

## 4. Scene and content strategy

- Boot scene initializes configuration and local save validation.
- Main menu/profile selection scene.
- Persistent gameplay root scene.
- World regions loaded additively through a RegionStreamingService.
- Region definitions and mission/curriculum content stored as versioned data assets.
- Addressables groups: Core (always local), InitialRegion (local), OptionalRegions (downloadable only if explicitly added later). Core campaign must never depend on remote catalog access.
- Use async loading, loading gates, cancellation and rollback on failure.
- Pool frequently spawned NPC props, effects and UI elements.

## 5. Simulation design

Use a fixed-step or scheduled simulation clock independent of render FPS. Nearby NPCs use detailed state machines and navigation; medium-distance NPCs use simplified schedule transitions; distant NPCs update only on meaningful time/event boundaries. Persist stable identifiers and compact state, not Unity object references.

## 6. Mission and learning design

Mission definitions are data-driven. Objectives expose explicit states (Locked, Available, Active, Completed, Failed/Abandoned where appropriate). Math tasks reference a versioned question definition and deterministic validator. Store attempts, hints used, answer result, topic and elapsed time without collecting unnecessary personal data.

## 7. Save design

- Stable profile and entity IDs.
- Versioned schema with migration tests.
- Transactions for multi-record updates.
- Autosave at safe checkpoints and before region unload/quit.
- Write-ahead/atomic replacement strategy appropriate to selected storage.
- Integrity checks and rotating local backups.
- Recovery flow that preserves last known-good save.
- Never store credentials or API secrets in client assets.

## 8. Android graphics/performance plan

- URP quality tiers and device capability detection.
- ASTC/ETC2 texture import profiles selected by supported GPU families.
- LOD groups, occlusion culling, baked lighting, GPU instancing and object pooling.
- Limit real-time lights, shadow distance, transparent overdraw and post-processing on low tiers.
- Async asset loading and region memory budgets.
- Enable and verify optimized frame pacing where supported.
- Profile on real devices during active gameplay and sustained sessions; use Unity Profiler, Android GPU Inspector/Perfetto and Android thermal/performance guidance.
- Initial acceptance target is stable 30 FPS on the agreed minimum device; 60 FPS is a capability-tier target, not a universal promise.

## 9. Testing strategy

- EditMode unit tests: math, curriculum data, mission transitions, schedules, save schema and migrations.
- PlayMode tests: movement, interaction, NPC routines, region streaming, mission completion and scene lifecycle.
- Integration tests: offline cold start, save/restart/resume, backup/restore and region boundary transitions.
- Android smoke tests: install, launch, touch input, pause/resume, storage, audio and offline mode.
- Performance tests: frame-time distribution, memory peak, loading duration, thermal drift and battery during representative gameplay.
- Regression suite required after each phase.
- Store test evidence and device/build identifiers; do not infer physical-device success from Editor tests.

## 10. Development sequence

A. Repository/Spec Kit foundation and Unity environment validation.  
B. Player vertical slice.  
C. First streamed world region.  
D. Offline save and interaction.  
E. NPC life simulation.  
F. Mission/story framework.  
G. Deterministic maths and initial curriculum.  
H. Profiles and dashboards.  
I. Expanded simulation and content.  
J. Optimization, accessibility, QA and release candidate.

## 11. Release and repository safeguards

- All work stays on feature branches until explicit approval.
- CI validates source structure and available automated tests.
- Android build workflow must use a verified Unity license/runner and configured secrets; do not assume hosted Unity builds are available.
- No release signing, tag, store upload, merge to main or public release without explicit authorization.
- Build artifacts are release candidates only after test evidence and user approval.

## 12. Decisions requiring validation, not assumptions

- Exact Unity 6 LTS patch and compatible package versions.
- Minimum supported Android version and device performance tier.
- Storage package selection and IL2CPP compatibility.
- Region size, memory budgets and target device baseline.
- Final asset pipeline and license audit.
- Whether teacher/family synchronization is included in first release or a later optional feature.


## 13. Additional Android performance practices from current platform guidance

- Evaluate Android Dynamic Performance Framework (ADPF) integration for supported devices so quality/workload can respond to thermal and performance hints; use safe fallbacks where unavailable.
- Evaluate Android Memory Advice API or equivalent memory-pressure signals to trim caches, reduce pooled objects and avoid out-of-memory termination.
- Enable and verify optimized Android frame pacing; validate actual frame-time consistency rather than relying only on average FPS.
- Use Perfetto/system tracing and Android GPU Inspector for frame-level CPU/GPU/memory investigations.
- Consider Android Performance Tuner only if a future Google Play distribution path is selected and its telemetry/privacy requirements are approved; it is not a prerequisite for offline gameplay.
- Use long-session tests because mobile devices may throttle after sustained load. Add adaptive quality steps (shadow distance, foliage density, render scale, effects and simulation distance) with hysteresis to avoid rapid oscillation.
- Keep the initial world region art-directed and dense, while using region streaming, LOD, occlusion, instancing, baked lighting and asset budgets to control cost. Prefer authored detail and strong composition over indiscriminate polygon/texture growth.
