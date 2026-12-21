# Tasks: Ultimate Maths Adventure

**Rule:** Do not mark a task complete without evidence. This is a dependency-ordered plan, not a claim that implementation has happened.

## A. Repository and toolchain foundation
- [ ] T001 Confirm repository baseline and preserve existing files.
- [ ] T002 Install/initialize official Specify CLI for the chosen coding-agent integration; verify `specify check`.
- [ ] T003 Pin Unity 6 LTS editor patch and Android Build Support version.
- [ ] T004 Create Unity project with URP and Android target; commit minimal project settings.
- [ ] T005 Pin compatible Input System, Cinemachine, Addressables and Test Framework packages.
- [ ] T006 Add Unity-appropriate .gitignore and asset-size/LFS policy.
- [ ] T007 Add CI validation for repository structure, C# formatting/static checks where available, and test execution.
- [ ] T008 Record architecture decisions, minimum device survey and asset provenance policy.

## B. Core bootstrap and player vertical slice
- [ ] T009 Create boot and persistent gameplay scene.
- [ ] T010 Implement configuration and dependency bootstrap.
- [ ] T011 Implement input abstraction using Unity Input System.
- [ ] T012 Implement third-person character motor with walk/run/jump and grounded checks.
- [ ] T013 Implement Cinemachine third-person camera and collision handling.
- [ ] T014 Implement animation state integration and transitions.
- [ ] T015 Implement responsive touch joystick, camera drag and context buttons.
- [ ] T016 Implement interaction interface and one interactable object.
- [ ] T017 Add pause/resume, application focus and Android lifecycle handling.
- [ ] T018 Add EditMode/PlayMode tests for movement state, input mapping and interaction.
- [ ] T019 Build and smoke-test on at least one physical Android device.

## C. First world region and streaming
- [ ] T020 Define region metadata, stable IDs, boundaries and spawn points.
- [ ] T021 Create initial terrain blockout and navigation paths.
- [ ] T022 Create school, marketplace and residential area blockouts.
- [ ] T023 Establish original/licensed environment asset pipeline and asset register.
- [ ] T024 Implement asynchronous additive region loading/unloading.
- [ ] T025 Add loading cancellation, failure rollback and duplicate-load protection.
- [ ] T026 Add region memory budgets, LOD and occlusion strategy.
- [ ] T027 Implement time-of-day and lightweight weather controller.
- [ ] T028 Test boundary traversal, repeated transitions and low-memory recovery.

## D. Offline persistence and player systems
- [ ] T029 Select and validate Android/IL2CPP-compatible local persistence package.
- [ ] T030 Define versioned profile, inventory, mission and world-state schemas.
- [ ] T031 Implement transactional save repositories and stable IDs.
- [ ] T032 Implement autosave checkpoints and save-before-unload.
- [ ] T033 Implement migrations, integrity checks and rotating backups.
- [ ] T034 Implement local profile create/select and character customization data.
- [ ] T035 Implement inventory and collectible system.
- [ ] T036 Test cold-start offline play, restart/resume, interrupted writes and restore.

## E. NPC and living-world simulation
- [ ] T037 Define NPC identity, role, schedule and behaviour data.
- [ ] T038 Implement navigation and proximity-based activation.
- [ ] T039 Implement nearby NPC state machine and interaction.
- [ ] T040 Implement schedule-based mid/far NPC simulation.
- [ ] T041 Implement dialogue graph and safe authored response options.
- [ ] T042 Implement relationship and significant-event memory records.
- [ ] T043 Implement one business/community simulation loop.
- [ ] T044 Persist NPC and world state and test repeatable schedule transitions.

## F. Story, quests and activities
- [ ] T045 Define data-driven quest and objective schemas.
- [ ] T046 Implement quest state machine, prerequisites and reward grants.
- [ ] T047 Implement dialogue choices and consequence flags.
- [ ] T048 Implement main-story and side-mission journal UI.
- [ ] T049 Implement mission checkpointing and restart recovery.
- [ ] T050 Author and test the first complete non-violent community-helping story mission.
- [ ] T051 Add objective/quest integration tests and save/resume tests.

## G. Mathematics and curriculum
- [ ] T052 Define curriculum catalog and versioned level/question schemas.
- [ ] T053 Implement deterministic arithmetic and unit-aware validators.
- [ ] T054 Implement question generators with seeded reproducibility.
- [ ] T055 Implement hints, worked explanations and retry rules.
- [ ] T056 Build Basic 4 15-level curriculum data and subject-review checklist.
- [ ] T057 Build Basic 5 15-level curriculum data and subject-review checklist.
- [ ] T058 Build Basic 6 15-level curriculum data and subject-review checklist.
- [ ] T059 Implement topic mastery, attempts and assessment records.
- [ ] T060 Implement first practical marketplace/budget mission end-to-end.
- [ ] T061 Test answer edge cases, rounding, fractions, units and progression.

## H. School, teacher and family systems
- [ ] T062 Define role permissions and local profile relationships.
- [ ] T063 Implement student dashboard.
- [ ] T064 Implement teacher class management and classroom codes.
- [ ] T065 Implement assignment creation and completion tracking.
- [ ] T066 Implement family dashboard with permitted learner views.
- [ ] T067 Implement downloadable local progress reports.
- [ ] T068 Test permissions, offline records and export integrity.

## I. Expanded simulation and content
- [ ] T069 Implement farming/measurement activity.
- [ ] T070 Implement construction/geometry activity.
- [ ] T071 Implement transport/speed-distance-time activity.
- [ ] T072 Implement sports/statistics activity.
- [ ] T073 Implement business cost/revenue/profit activity.
- [ ] T074 Expand NPC routines, relationships and community events.
- [ ] T075 Expand streamed regions only after memory/performance gates pass.
- [ ] T076 Add audio, subtitles, accessibility and settings.
- [ ] T077 Complete asset license/provenance review.

## J. Optimization, QA and release candidate
- [ ] T078 Establish minimum Android device and graphics-tier matrix.
- [ ] T079 Profile active gameplay CPU/GPU/frame-time on real devices.
- [ ] T080 Profile memory, region transitions and cold/warm loading.
- [ ] T081 Run sustained thermal and battery tests.
- [ ] T082 Tune URP quality tiers, texture compression, LOD, culling and pooling.
- [ ] T083 Validate frame pacing and touch-to-display responsiveness.
- [ ] T084 Run full offline, save/recovery, curriculum and story regression suites.
- [ ] T085 Run install/upgrade/uninstall and storage-permission tests.
- [ ] T086 Resolve all critical/high-severity defects and rerun affected tests.
- [ ] T087 Produce a release-candidate APK/AAB with reproducible build metadata.
- [ ] T088 Publish test report and request explicit release approval; do not publish/merge automatically.

## Completion definition
The project is not complete until all required tasks are evidenced, the acceptance criteria in `spec.md` pass, Spec Kit convergence reports no remaining required tasks, and the Android release candidate has been installed and exercised on the declared supported devices.


## K. Additional Android performance engineering
- [ ] T089 Evaluate ADPF/device thermal signals and implement graceful quality/workload scaling where supported.
- [ ] T090 Evaluate memory-pressure notifications and implement safe cache/pool trimming.
- [ ] T091 Verify optimized frame pacing and capture Perfetto/Android GPU Inspector evidence for representative scenes.
- [ ] T092 Run sustained-session tests and verify adaptive quality does not oscillate or corrupt simulation/save state.


## L. Master design implementation and content validation
- [ ] T093 Read and reconcile the Master Game Design Blueprint against the constitution, specification and implementation plan; record any contradiction as an ADR before coding.
- [ ] T094 Pin and document Unity 6000.6.12f1 and the compatible Android toolchain, Android toolchain and compatible package versions; verify a clean reproducible project open.
- [ ] T095 Survey and select minimum, mid-tier and high-tier Android test devices; record hardware/OS requirements and baseline profiling scenes.
- [ ] T096 Create the Asempa District world map, region-cell layout, navigation graph, spawn points and memory estimates.
- [ ] T097 Create validated data schemas and unique IDs for the 30 canonical NPCs in MASTER_GAME_DESIGN.md.
- [ ] T098 Author, validate and test the 30 NPC daily schedules, route destinations, fallback states and mission interruption rules.
- [ ] T099 Implement NPC simulation tiers, concurrency caps, deterministic scheduling and safe navigation recovery.
- [ ] T100 Author NPC dialogue graphs, character sheets, role props, relationship flags and significant-event memory rules.
- [ ] T101 Create vehicle route and stop data for trotro, taxi, school bus, delivery van, farm utility vehicle and bicycles; test safe route state transitions.
- [ ] T102 Create main-story chapter data for The Asempa Community Project and test mission prerequisites, branches, rewards and save/resume.
- [ ] T103 Create and validate the 45 Basic 4–6 level records against the approved level template and curriculum-review checklist.
- [ ] T104 Produce original visual target boards and asset budgets for each district location, the player, NPC cast, vehicles and UI.
- [ ] T105 Establish asset provenance/license records and validate imported asset size, texture, mesh, LOD and platform settings.
- [ ] T106 Implement Performance/Balanced/High quality tiers and profile adaptive quality behaviour on the device matrix.
- [ ] T107 Verify every required HUD/menu control through automated or documented manual interaction tests.
- [ ] T108 Complete the blueprint's offline, persistence, NPC, mission, curriculum, accessibility, performance and release acceptance matrix.


## M. First playable prototype implementation and verification
- [ ] T109 Add the pinned Unity 6000.6.12f1 project scaffold and compatible URP/Test Framework dependencies.
- [ ] T110 Implement and verify automated URP asset creation and assignment for all quality levels.
- [ ] T111 Implement third-person player movement, camera follow/orbit, Android touch controls and interaction feedback.
- [ ] T112 Implement the canonical 30-NPC data roster and prototype schedule-driven movement with stable NPC IDs.
- [ ] T113 Implement a first in-world mathematics activity with deterministic answer validation and completion feedback.
- [ ] T114 Implement local player save/resume with backup recovery and interrupted-write tests.
- [ ] T115 Add EditMode tests for maths validation, NPC roster integrity and activity completion.
- [ ] T116 Configure Unity CI to run EditMode tests before producing a development APK.
- [ ] T117 Resolve Unity license activation for CI; run the workflow and fix every compilation, test or build failure.
- [ ] T118 Install the generated development APK on physical Android devices and test touch controls, save/resume, performance and crash recovery.
- [ ] T119 Replace all greybox primitives with original production-quality art, rigs, animations, audio and reviewed licensed assets.
- [ ] T120 Expand from the single market proof-of-concept into the complete authored district, mission campaign, 45 curriculum levels and dashboards.
