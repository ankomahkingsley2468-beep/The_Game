# ULTIMATE MATHS ADVENTURE — MASTER GAME DESIGN & ENGINEERING BLUEPRINT

**Document status:** Governing design baseline for implementation  
**Project:** Ultimate Maths Adventure  
**Target:** Android-first, offline-first, third-person 3D educational open-world life adventure  
**Engine baseline:** Unity 6.7 LTS, pinned to an exact verified editor patch before project creation  
**Rendering:** Universal Render Pipeline (URP)  
**Primary runtime language:** C#  
**Design rule:** This document is authoritative unless the user explicitly approves a recorded amendment.

---

## 0. Purpose, truth standard and non-negotiable rules

This document converts the approved game vision into implementable systems, content, character schedules, engineering constraints and acceptance tests. It is not evidence that these systems already exist. Each feature moves through design, implementation, automated verification, Editor verification and physical Android verification. Reports must identify which level has actually passed.

The game must:
1. Feel like a polished, cinematic, explorable 3D world rather than a quiz app with a 3D menu.
2. Teach mathematics through purposeful activities in the world, not constant disconnected pop-up quizzes.
3. Have a believable, persistent community whose characters have authored identities, jobs, routines, goals and relationships.
4. Work offline for all core gameplay and local learning.
5. Scale visual quality to real Android hardware without pretending every phone can run maximum settings.
6. Preserve approved school/family profiles, Basic 4–6 curriculum, 15 levels per class, Living World Simulation, Dynamic Story Universe and Virtual Learning and Life Simulation Universe.
7. Remain age-appropriate, non-violent and safe: exploration, helping, sports, construction, community projects, puzzles and friendly competition; no realistic weapon combat or graphic violence.
8. Never label a concept image, blockout, placeholder, uncompiled source tree or untested APK as a finished playable game.

### Change control
Any change to engine, core architecture, first-release scope, learning model, offline requirements, performance targets, named NPC canon or safety rules must be recorded in an Architecture Decision Record (ADR), with reason, impact, migration plan and tests. Do not silently omit an approved feature to make a phase easier.

---

## 1. Product identity and player promise

**Genre:** Third-person open-world educational adventure + community life simulation + practical mathematics.

**Player promise:** “Explore a living community, meet people, help solve real problems, build skills and discover how mathematics works in everyday life.”

The player is a young learner arriving in a welcoming fictional Ghana-inspired district. They create a character, meet a guide, explore the district, join school and community activities, and gradually become a trusted problem-solver. The story is not about defeating enemies. Progress comes from curiosity, cooperation, responsibility, creativity and applying knowledge.

**Core play loop**
1. Explore a place and notice a need, opportunity or story.
2. Meet a character and understand their goal.
3. Accept an activity or choose to explore first.
4. Gather information or objects from the environment.
5. Apply mathematics in context: estimate, measure, calculate, compare, budget, plan or interpret data.
6. Make a choice and see a clear consequence.
7. Receive feedback, explanation, reward and a record of learning.
8. Return later to see the world and characters respond to progress.

No mandatory timed pressure for ordinary learning. Optional timed challenges must be clearly identified, adjustable and never the only way to progress.

---

## 2. Engine, languages and toolchain decision

### 2.1 Engine: Unity 6.7 LTS + URP

Use Unity 6.7 LTS as the current production baseline because it is the available Unity 6 long-term-support release at the time of this specification. Pin the exact patch (for example, the newest verified 6000.6.x patch available when the project environment is provisioned); do not float to an untested editor version. LTS is selected for a stable production foundation, not because an engine version alone guarantees speed.

URP is mandatory for the Android-first rendering path. Do not use HDRP for the Android game. Create separate quality tiers and verify each feature on the actual GPU families in the device matrix. Newer Unity 6.7 rendering features such as Surface Cache GI or Neural Texture Compression may be evaluated as optional high-tier capabilities only after compatibility, memory and frame-time tests; the baseline must not depend on them.

### 2.2 Programming and content languages

| Language / format | Use | Rule |
|---|---|---|
| C# | All gameplay, simulation, UI, save, mission, math and platform logic | Primary and maintainable runtime language |
| Burst-compatible C# (HPC# subset) | Measured CPU-heavy batch work such as crowd schedule updates or procedural calculations | Use Jobs + Burst only where profiling proves a benefit |
| Shader Graph / HLSL | Custom URP materials and effects | Only for measured visual needs; maintain simple fallbacks |
| JSON / ScriptableObjects | NPC definitions, schedules, missions, curriculum and balancing data | Version, validate and migrate content |
| SQL | Local structured persistence | Parameterized queries, schema migrations and transaction tests |
| Python | Optional offline editor/build/content-validation tools | Not required by the shipped Android app |
| Kotlin / Java | Android-native bridge only if Unity APIs cannot provide a required capability | Small, isolated plugins; not a second gameplay codebase |
| C++ / Rust | Not selected for ordinary gameplay | Add native code only for a proven bottleneck or platform requirement, with maintenance justification |

**Why not write the whole game in Rust or C++?** The main bottleneck in a mobile 3D game is usually rendering, asset size, memory, physics, simulation frequency, loading or poor algorithms—not the spelling of the programming language. Unity's mature Android pipeline, editor, URP, profiling, asset workflow and C# ecosystem are the practical choice. Burst compiles supported high-performance C# jobs to optimized native code for suitable CPU work. Native code adds build, debugging and compatibility costs and is not a blanket speed upgrade.

### 2.3 Required Unity packages and services

Pin exact compatible versions in the project manifest and commit the lock file:
- Universal Render Pipeline.
- Input System.
- Cinemachine.
- Addressables.
- Unity Test Framework.
- AI Navigation / NavMesh components.
- TextMeshPro or the verified UI text stack.
- Localization package if multilingual UI is implemented.
- Unity Profiler/Performance Testing tools as appropriate.
- Android Build Support, SDK/NDK and OpenJDK versions supported by the pinned editor.

Use built-in Unity systems first. Every third-party package requires a compatibility, maintenance, license, size, IL2CPP and Android-device review. Avoid adding packages merely because they are popular.

### 2.4 Project configuration

- Android is the first build target; portrait/landscape orientation is decided during the first playable UI prototype and then pinned consistently.
- Use IL2CPP for release builds after confirming package compatibility; use ARM64 as the baseline release architecture.
- Development builds include diagnostics and profiling markers; production builds disable verbose diagnostics and protect private data.
- Use Git LFS or an equivalent reviewed binary-asset strategy for large source assets.
- Keep Unity editor version, package manifest, package lock, Android toolchain and build settings reproducible.
- Use a clean boot scene and a persistent game-services root.

---

## 3. Performance architecture: how the game avoids lag

No engine or language can guarantee “no lag.” The engineering objective is stable frame pacing, predictable memory use and graceful quality scaling on declared devices.

### 3.1 Initial measurable targets

These are targets to validate, not claims of existing performance:
- Baseline: stable 30 FPS on a declared minimum supported Android device in the representative first region.
- Higher tier: target 60 FPS where sustained device capability permits.
- Frame-time budget: approximately 33.3 ms at 30 FPS and 16.7 ms at 60 FPS; investigate recurring spikes, not only averages.
- No gameplay freeze during ordinary region transitions; loading UI must remain responsive.
- No core gameplay network dependency.
- No known repeatable crash, save corruption or progression blocker at release gate.

Minimum Android OS, RAM, GPU, storage and chipset are not guessed. Select them after surveying available target devices and measuring the first representative build.

### 3.2 Rendering and asset budgets

- URP Forward rendering as the baseline; evaluate other URP paths only with device evidence.
- Physically Based Rendering materials, but use authored texture detail rather than excessive shader complexity.
- Baked lighting and light probes for static environments; limited real-time lights and short shadow distances on low tiers.
- LOD groups for buildings, trees, props and characters; impostors/billboards for distant foliage where suitable.
- Occlusion culling in dense built areas; frustum culling everywhere.
- GPU instancing for repeated props and vegetation.
- Texture compression selected by supported GPU family (ASTC where supported, ETC2 fallback where required); avoid oversized textures.
- Texture streaming and sensible mipmaps; cap simultaneous high-resolution texture residency.
- Mesh compression, sensible vertex counts, shared materials and atlasing where it helps.
- Pool repeated objects, particles and UI items; never instantiate/destroy large crowds every frame.
- Avoid costly transparent overdraw, full-screen effects, excessive real-time reflections and unnecessary post-processing.
- Every final asset receives a documented polygon, texture, material, animation and memory budget.

### 3.3 CPU and simulation budgets

- Use event-driven updates instead of polling every object every frame.
- Keep physics fixed-step work limited; use simple colliders for ordinary NPCs and props.
- Nearby NPCs: detailed behaviour at controlled update rates; not every NPC runs expensive decision logic every rendered frame.
- Mid-distance NPCs: schedule/waypoint simulation at lower frequency.
- Distant NPCs: time/event-based state updates only; no active Animator or NavMesh agent when unloaded.
- Use Jobs/Burst for proven parallel CPU workloads only; profile before and after.
- Avoid synchronous disk reads, large allocations and LINQ-heavy hot loops in per-frame code.
- Use incremental, cancellable asynchronous loading and unload unused assets.

### 3.4 Adaptive quality

Provide Performance, Balanced and High presets. Device capability detection selects a safe starting preset, while the player may lower settings. Monitor sustained frame-time and supported thermal/memory signals. If pressure rises, step down in this order: render scale, shadow distance/resolution, foliage density, distant simulation frequency, effects density, then optional visual extras. Use hysteresis/cooldowns so settings do not flicker up and down. Never reduce math correctness, save reliability, mission logic or accessibility to gain FPS.

### 3.5 Profiling and evidence

Use Unity Profiler, Frame Debugger, Memory Profiler, Android GPU Inspector and Perfetto where available. Measure active play, crowded areas, region transitions, weather, school/market scenes and long sessions after the device warms up. Record device model, OS, build hash, graphics preset, scene, duration, frame-time percentiles, memory peak, thermal behaviour and test outcome. An Editor result is not an Android-device result.

---

## 4. World universe and map design

### 4.1 First playable region: Asempa District

Asempa District is a fictional, Ghana-inspired community. It is a polished first district, not a claim to have built an entire country. Initial target footprint: approximately 1.2 km × 1.2 km of authored world, divided into streamable cells of roughly 200–250 m. Final scale and memory limits are adjusted after device profiling.

**District layout**
1. **Asempa Welcome Square:** arrival point, community noticeboard, guide NPC, map and tutorial.
2. **Residential Crescent:** homes, small gardens, shared courtyard, community water point and safe footpaths.
3. **Asempa Basic School:** classrooms, headteacher's office, library, assembly courtyard, canteen, sports field and school garden.
4. **Central Market:** produce stalls, cloth shop, provisions shop, scale/measurement counter, storage area and market square.
5. **Transport Junction:** bus/trotro stop, taxi stand, pedestrian crossings, timetable board and small vehicle depot.
6. **Greenfield Farms:** crop plots, irrigation channel, tool shed, produce collection point and compost area.
7. **Builders' Yard:** safe construction-learning site, material store, measuring station and incomplete community pavilion.
8. **Sports Park:** football field, running track, court, score board and equipment store.
9. **Community Clinic & Help Centre:** health education and community support setting; no diagnosis or treatment gameplay.
10. **Riverwalk Nature Area:** footbridge, observation points, clean-up activity, trees and environmental learning trail.

Landmarks must be visually distinct and visible from navigational viewpoints. Streets and paths must connect logically; no NPC should walk through locked doors, walls or inaccessible terrain. Add signs, maps, landmarks and a compass/map option to reduce confusion.

### 4.2 World clock and environment

Use a simulation clock separate from frame rate. A suggested full in-game day is 48 real-world minutes, configurable after playtesting: 24 minutes daylight and 24 minutes evening/night. The clock pauses or advances according to explicit game-state rules; it must not punish a learner for leaving the app.

Weather states for the first region: clear, cloudy, light rain and post-rain. Weather changes are authored and bounded; avoid expensive dynamic weather on low tiers. Weather may affect ambience and selected activities but must not randomly block required curriculum progression.

### 4.3 Region streaming

- Core boot, profile, first region and first campaign assets are installed locally.
- Region catalog defines stable region IDs, boundaries, dependencies, spawn points and memory estimates.
- Load adjacent cells asynchronously before entry; unload only after player/NPC/save state is safely checkpointed.
- Keep a small safety ring of active cells around the player.
- Never unload an NPC with an unsaved mission-critical interaction.
- If loading fails, show a recoverable message and return to the last safe point; do not lose progress.
- Optional future regions may be installed later, but the initial campaign must not need internet or remote Addressables.

---

## 5. Player character and controls

### 5.1 Player profile and appearance

Players create a local learner profile and choose an age-appropriate fictional avatar. Customization includes a modest set of hairstyles, skin-tone options, face presets, tops, bottoms, footwear, accessories and colour choices. All options are respectful and non-stereotyped. No paid random loot, appearance scoring or body-rating mechanics.

The player avatar has:
- Stable profile and character IDs.
- Name/nickname chosen for local play (no public display by default).
- Outfit and cosmetic inventory.
- Animation controller and locomotion state.
- Interaction state and current mission state.
- Learning progress linked to the profile, not to a transient scene object.

### 5.2 Movement and interaction

Required actions: walk, run, optional sprint with sensible stamina-free default, jump over designed obstacles, climb only authored safe routes, talk, inspect, collect, use, sit where authored, and use transport as a passenger. Controls must be responsive and configurable.

**Touch layout**
- Left virtual joystick: movement.
- Right-side drag area: camera orbit.
- Context button: changes label to Talk / Interact / Collect / Enter / Use.
- Separate jump button where needed.
- Mission/map/journal/settings buttons in a non-obstructive HUD.
- Large touch targets, safe margins, sensitivity settings and left-handed layout option.

No action may require precise multi-finger gestures to complete a required math task. Provide pause/resume and handle Android app backgrounding safely.

### 5.3 Player behaviour and agency

The player may explore freely within unlocked boundaries, talk to available NPCs, accept or decline optional tasks, revisit places, choose among authored dialogue options and decide the order of available activities. The game never forces a single personality or moral identity. Consequences are understandable and proportionate; mistakes lead to helpful feedback and retry routes rather than humiliation.

---

## 6. Vehicle and transport system

Vehicles create a believable district and teach distance, time, routes, timetables and safe road awareness. They are not a high-speed stunt system.

**First-release vehicle roster**
- Community minibus/trotro: fixed route, stop schedule, passenger boarding and fare calculation.
- Taxi: short authored passenger trips, fare estimation and route choice.
- School bus: scheduled school route, safety stop points and passenger count.
- Delivery van: NPC-driven market/farm deliveries with quantity and time objectives.
- Small farm utility vehicle: restricted to farm paths and NPC operation in the first release.
- Bicycles: optional player/NPC transport on designated paths, with safe speed and collision rules.

**Vehicle rules**
- All traffic obeys authored lanes, speed limits, crossings and stop points.
- Pedestrians have right-of-way at marked crossings.
- NPC drivers use route/waypoint graphs and simple traffic states: parked, waiting, moving, yielding, stopping, boarding and unloading.
- No uncontrolled vehicle physics simulation for distant traffic; use low-cost deterministic route movement.
- First release: player rides as passenger and may interact with schedules/fares. Player driving is a later optional feature only after safe controls, camera, collision and device-performance tests.
- Vehicle missions teach timetable reading, money, distance, speed, elapsed time, passenger counts and route planning.
- Vehicle state, passenger count and mission deliveries persist only when relevant to active missions; distant traffic is cosmetic and may be regenerated deterministically.

---

## 7. NPC population: authored roster and simulation contract

### 7.1 Population budget

The first district has **30 unique authored named NPCs**. This is the canonical first-release roster, not a random crowd count. A normal camera view should show a small, believable number of fully animated people; the whole roster exists in the world schedule, but only nearby characters receive expensive full simulation. Additional background pedestrians may be non-persistent ambience agents and must never impersonate a named character.

Target concurrency is measured, not assumed: nearby detailed agents are capped initially at 6–8; mid-range simplified agents at 8–12; all remaining NPCs are schedule records. Reduce these caps if the minimum device requires it.

### 7.2 Shared NPC data model

Every named NPC must have:
- Unique immutable NPC ID and display name.
- Age band appropriate to the role (no unnecessary exact birth date).
- Occupation, home, work location and usual route.
- Daily schedule with time windows, fallback state and exception days.
- Personality traits expressed as bounded behaviour values (helpfulness, patience, curiosity, punctuality); no diagnostic labels.
- Needs/goals relevant to gameplay (finish work, open shop, attend school, deliver produce).
- Relationship links to selected characters.
- Dialogue graph with authored safe lines and player choices.
- Memory flags for significant events only (mission completed, promise kept, project repaired); no hidden surveillance of every player action.
- Navigation profile, animation set, interaction radius and accessibility fallback.
- Save record and deterministic schedule seed.

### 7.3 Canonical 30-NPC roster

All names and characters below are fictional. These are the first district's authored cast. Their exact dialogue and animation clips are production content tasks; the role, schedule and behaviour below are mandatory design constraints.

| ID / NPC | Job and home | Daily route and schedule | Behaviour, purpose and links |
|---|---|---|---|
| N01 Ama Serwaa | Community guide; Welcome Square | 07:00 home → 08:00 Welcome Square → 12:00 market walk → 16:00 Square → 18:00 home | Greets new players, explains map, offers tutorial and district notices. Patient, remembers tutorial completion; linked to all service NPCs. |
| N02 Mr. Kofi Mensah | Headteacher; school office | 06:45 home → 07:15 school gate → 08:00 office/assembly → 12:30 classrooms → 15:30 school garden → 17:00 home | Assigns school/community projects, explains class goals and teacher-facing systems. Punctual, encourages retry; linked to teachers and students. |
| N03 Esi Owusu | Mathematics teacher; school | 07:00 home → 07:45 classroom → 10:00 library → 12:00 staff room → 14:00 garden → 16:00 home | Gives contextual hints, checks understanding and introduces measurement/budget activities. Does not reveal answers before the player attempts. |
| N04 Kojo Antwi | Science and environment teacher; school | 07:00 home → 08:00 science room → 10:30 riverwalk → 13:00 school → 15:30 garden | Runs nature, data collection and environmental missions; links to farm and clinic characters. |
| N05 Abena Boateng | School librarian; library | 07:30 home → 08:00 library → 12:00 assembly courtyard → 13:00 library → 16:00 home | Provides optional reading clues, map references and learning resources; quiet, organized; remembers books/clues found. |
| N06 Yaw Asare | School caretaker; school grounds | 06:00 home → 06:30 school grounds → 09:00 workshop → 12:00 canteen → 15:30 gate → 17:00 home | Maintains school objects and introduces perimeter/area repair tasks. Uses safe tool animations only. |
| N07 Akosua Frimpong | Canteen owner; school canteen | 06:30 home → 07:00 market → 08:00 canteen → 12:00 serving → 15:00 storage → 16:30 home | Teaches quantities, fractions, unit prices and stock counting; linked to market traders. |
| N08 Nana Kwame | Student peer and football captain; school/residential | 07:00 home → 07:45 school → 12:30 field → 15:30 sports park → 17:30 home | Friendly companion for sports statistics, teamwork and optional exploration; not a rival who humiliates the player. |
| N09 Adjoa Nyarko | Student peer and art-club organizer; school/residential | 07:15 home → 08:00 school → 12:30 art room → 15:00 Welcome Square → 17:00 home | Gives map sketching, pattern and shape activities; linked to librarian and builders. |
| N10 Mr. Daniel Ofori | Market coordinator; market office | 06:00 home → 06:30 market office → 09:00 stall rounds → 13:00 storage → 16:00 market square → 17:00 home | Coordinates market-day events, stall locations and fair trading rules; gives budget and data tasks. |
| N11 Mansa Quaye | Fruit and vegetable seller; market stall A | 05:45 home → 06:15 farm collection → 07:00 stall A → 12:00 break → 13:00 stall → 17:00 home | Weighs produce, prices items and teaches mass, multiplication, change and comparison. |
| N12 Kwesi Badu | Provisions shopkeeper; market stall B | 06:30 home → 07:00 shop → 12:30 supplier check → 13:00 shop → 18:00 home | Teaches unit price, stock, discounts and simple profit; linked to delivery van route. |
| N13 Efua Sarpong | Cloth and craft seller; market stall C | 07:00 home → 07:45 stall → 11:30 cloth supplier → 13:00 stall → 17:00 home | Teaches length, patterns, area and simple design measurement; links to art club. |
| N14 Ibrahim Sule | Scale and measurement attendant; market weighing point | 06:30 home → 07:00 weighing point → 12:00 market office → 13:00 weighing point → 16:00 home | Explains calibrated scales and units; offers estimate-then-measure activities. |
| N15 Akua Danso | Market storekeeper; storage shed | 06:00 home → 06:30 storage → 10:00 stalls → 13:00 inventory desk → 16:30 home | Tracks crates and inventory, introduces tables, tally marks and stock arithmetic. |
| N16 Kwaku Frimpong | Trotro driver; transport junction | 05:30 home → 06:00 depot → scheduled route loops 06:30–10:00 → 10:30 rest → 12:00–17:00 route → 18:00 depot | Drives only authored safe route; explains stops, fare, timetable and elapsed time. |
| N17 Maame Yaa | Taxi driver; taxi stand | 06:30 home → 07:00 taxi stand → short trip loops → 12:00 break → 13:00 stand → 17:00 home | Offers safe passenger trips and route comparison; teaches distance/time/fare estimates. |
| N18 Seth Agyeman | School bus driver; depot | 06:00 depot → 06:30 school route → 08:00 depot → 14:00 school → 15:00 route → 16:30 depot | Runs fixed school route, waits at safe stops and teaches passenger counts/timetables. |
| N19 Linda Appiah | Transport dispatcher; junction kiosk | 06:00 kiosk → 09:00 bus stop rounds → 12:00 timetable desk → 15:00 junction → 17:00 home | Updates route board, announces delays and supports timetable-reading missions. |
| N20 Yaw Boateng | Farmer; Greenfield Farm | 05:30 home → 06:00 crop plots → 09:00 irrigation → 12:00 shed → 14:00 plots → 17:00 home | Plans crop rows, planting quantities, area and harvest estimates; linked to market sellers. |
| N21 Abena Kusi | Irrigation and garden coordinator; farm | 06:00 home → 06:30 irrigation channel → 09:30 school garden → 12:00 farm → 15:00 tool shed → 17:00 home | Demonstrates water measurement, time intervals and fair resource planning. |
| N22 Michael Tetteh | Produce delivery coordinator; farm/depot | 06:00 depot → 07:00 farm collection → 09:00 market delivery → 12:00 depot → 14:00 school delivery → 16:00 home | Manages crate counts, route plans, capacity and delivery records; uses van as NPC driver. |
| N23 Josephine Addo | Builder and site supervisor; Builders' Yard | 06:30 home → 07:00 yard → 09:00 pavilion site → 12:00 material store → 14:00 site → 17:00 home | Leads safe pavilion construction activity: length, perimeter, area, material estimates and plans. |
| N24 Daniel Koomson | Carpenter; Builders' Yard | 07:00 home → 07:30 workshop → 10:00 pavilion site → 12:00 workshop → 15:00 site → 17:00 home | Demonstrates measuring, shapes and pattern fitting; no dangerous tool interaction by player. |
| N25 Mary Amponsah | Sports coach; Sports Park | 06:00 home → 06:30 track → 08:00 school → 12:00 sports park → 16:00 practice → 18:00 home | Runs optional races and team challenges; teaches time, score, averages and simple probability. |
| N26 Emmanuel Osei | Scorekeeper and equipment steward; Sports Park | 07:00 home → 07:30 equipment store → 09:00 field → 12:00 scoreboard → 15:00 field → 17:00 home | Records scores, counts equipment and introduces tables/graphs; linked to coach and students. |
| N27 Nurse Akua Mensimah | Community health educator; clinic | 07:00 home → 07:30 clinic → 12:00 community centre → 13:00 clinic → 16:30 home | Provides age-appropriate general health education and safe community support missions; no medical diagnosis or treatment simulation. |
| N28 Peter Nartey | Community project coordinator; Help Centre | 07:00 home → 08:00 Help Centre → 10:00 Welcome Square → 13:00 pavilion site → 16:00 Help Centre → 17:00 home | Tracks community project goals, volunteer counts, budgets and progress; links all district leaders. |
| N29 Afia Sika | Nature volunteer; Riverwalk | 06:00 home → 06:30 riverwalk → 09:00 school visit → 12:00 riverwalk → 15:00 community centre → 17:00 home | Organizes clean-up, sorting and environmental data missions; positive, observant and patient. |
| N30 Uncle Yaw | Repair and bicycle shop owner; Residential Crescent | 07:00 home → 07:30 shop → 12:00 market supplier → 13:00 shop → 17:00 home | Maintains bicycles and community objects; teaches parts counting, simple costs and safe route checks. |

### 7.4 NPC schedule rules

- Schedules use named time blocks, not hard-coded per-frame timers.
- If an NPC cannot reach a destination, use a fallback state at a safe nearby point and log a diagnostic; never teleport visibly in front of the player.
- NPCs may pause to talk, serve a customer, attend an event or respond to a mission. On completion, resume at the next valid schedule block.
- School days, market days and community-event days are data-driven calendar variants.
- A named NPC has one canonical identity and one persisted state; do not spawn duplicates when scenes stream.
- Dialogue is authored and reviewed. Optional generative dialogue is not a launch dependency and may not invent curriculum answers, private facts or unsafe instructions.

### 7.5 NPC AI state model

Common states: Sleeping/AtHome, Commuting, Working, Serving, Teaching, Learning, Socializing, Travelling, Resting, TalkingToPlayer, ParticipatingInEvent, ReturningHome, Unavailable, RecoveryFallback.

Decision order:
1. Active story/mission interaction with explicit priority.
2. Safety/navigation recovery.
3. Scheduled work or school commitment.
4. Relationship/social event.
5. Idle ambient behaviour.

Use finite-state machines plus small utility scores for choosing among permitted actions. Do not use an unconstrained language model to control navigation, finances, schedules or mission completion. Nearby NPCs use NavMesh; distant NPCs use route nodes and time transitions. The system must be deterministic under a fixed seed for automated tests.

### 7.6 Relationship and memory system

Store only selected, gameplay-relevant facts: met player, tutorial completed, helped with project, delivered item, attended event, unlocked story branch. NPCs can respond with changed dialogue, availability or community-event participation. Do not store every conversation or collect sensitive personal information. Relationship changes are bounded and explainable; there is no popularity ranking or social punishment.

---

## 8. Living World Simulation

### 8.1 Systems

- Day/night and authored calendar.
- Weather and ambience.
- School timetable and school events.
- Market opening, customer flow and stock state.
- Farm planting/growth/harvest stages.
- Delivery routes and inventory movement.
- Sports practice and community events.
- Construction project stages.
- Riverwalk clean-up and community stewardship.
- Public transport routes and timetables.

### 8.2 Simulation fidelity tiers

| Tier | When used | What runs |
|---|---|---|
| Near | Player can see/interact | Animation, navigation, interaction, schedule and mission logic |
| Mid | Same region, outside interaction range | Simplified waypoint movement, schedule state and essential event reactions |
| Far | Region not active | Time-based schedule transitions, compact business/inventory updates and mission-critical state |
| Dormant | No relevant change expected | Persisted state only; no continuous update |

Simulation must never depend on rendering FPS. A farm harvest or delivery event is resolved through a deterministic simulation tick and stored as a state transition.

### 8.3 Economy

Use a closed, fictional in-game economy with clear item prices and simple records. Prices are authored for educational objectives, not real-world financial advice. Player cannot purchase real-money items in the first release. No gambling, loot boxes or random paid rewards. All rewards are transparent and earned through activities.

---

## 9. Dynamic story universe and mission architecture

### 9.1 Main story: “The Asempa Community Project”

The district is preparing a community learning and recreation pavilion. The project needs fair planning, measured materials, a manageable budget, transport coordination, volunteer schedules and community feedback. The player helps characters solve practical problems step by step. The story connects school, market, farm, transport, construction and sports.

### 9.2 Story chapters

1. **A New Day in Asempa:** arrival, profile, guide, movement and map tutorial.
2. **The Market's Missing Count:** stock, tally marks, multiplication, weighing and change.
3. **A Better School Garden:** area, perimeter, rows, fractions and water planning.
4. **The Pavilion Plan:** shapes, measurement, scale drawings and material estimates.
5. **On Time, Together:** route maps, timetables, elapsed time and passenger counts.
6. **The Community Sports Day:** scores, averages, tables, graphs and fair team planning.
7. **Asempa Celebration:** project budget, progress review, choices and celebration.

Each chapter contains a main mission chain, optional side missions, at least one character moment, a practical maths objective, a clear completion condition, a retry path and a saved checkpoint.

### 9.3 Mission schema

Every mission definition includes: immutable mission ID, title, summary, chapter, recommended class/topic, prerequisites, start NPC/location, objective list, objective dependencies, interactable IDs, question/validator IDs, hints, failure/retry policy, reward, choice flags, completion event, save checkpoints and content version.

Objective states: Locked → Available → Active → Completed. Optional Abandoned state may be used for non-essential tasks. Required campaign tasks must not become permanently missable. A mission can be resumed after app closure or region unloading.

### 9.4 Dynamic consequences

Player choices can change project order, which NPC helps, dialogue tone, event decorations, or which optional activity opens next. Choices must not lock a learner out of required mathematics. Every branch rejoins the core learning path or has an equivalent alternative.

---

## 10. Mathematics curriculum and learning engine

### 10.1 Initial scope

Basic 4, Basic 5 and Basic 6; 15 levels each; 45 initial levels. Each level is a curated sequence of practical missions and learning checkpoints. Curriculum content must be mapped to the relevant Ghana education standards and reviewed by a qualified subject educator before release. Do not invent curriculum alignment claims.

### 10.2 Topic coverage

- Number, place value, operations and estimation.
- Fractions, decimals, percentages and ratios.
- Money, budgeting, unit price, change, discount, cost, revenue, profit and loss.
- Measurement: length, mass, capacity, time and temperature where relevant.
- Perimeter, area, volume, shapes, angles and spatial reasoning.
- Distance, speed, time, timetables and route maps.
- Tables, tally marks, graphs, averages and data interpretation.
- Patterns, logical reasoning and age-appropriate probability.

### 10.3 Level template

Each level must define:
1. Class, level number and curriculum objective.
2. Prerequisite skills and vocabulary.
3. Story context and location.
4. NPC or environmental trigger.
5. Player action and required observation.
6. Mathematics task(s) and input format.
7. Deterministic answer validator, units and rounding rule.
8. Hint ladder (observation hint → method hint → worked example after attempt).
9. Retry and accessibility rules.
10. Explanation linked to the real-world activity.
11. Assessment evidence and mastery rule.
12. Reward and story consequence.
13. Automated test cases, including boundary values and common mistakes.

### 10.4 Correctness and AI boundary

C# validators and authored content are the only authority for correctness. Use decimal/integer arithmetic where appropriate; explicitly define rounding, tolerance, unit conversion and accepted equivalent forms. Seed random question generation for reproducibility. AI may rephrase an explanation from approved content but cannot invent an answer key or mark an answer correct. If optional AI is unavailable, all learning continues offline.

### 10.5 Progression

Track attempts, hints used, correct/incorrect status, topic, elapsed activity time and mastery evidence. Avoid punishing repeated attempts. Mastery can require a configurable number of varied successful tasks, not a single lucky answer. Student dashboards explain progress in positive language.

---

## 11. Profiles, school and family systems

- Local learner profiles and avatar saves.
- Student dashboard: current class, level map, topics explored, achievements and learning history.
- Teacher role: create local classes, assign activities, view permitted class progress and export local reports.
- Family role: view permitted learner progress and achievements.
- School role: manage authorized class/teacher relationships where included.
- Role permissions are explicit and tested; a student cannot access teacher-only controls.
- Offline profile and progress functions must work without login to a remote service.
- If synchronization is added later, use conflict-aware queues and never overwrite newer local progress silently.
- Minimize personal data. Do not require exact home address, public profile, public chat or precise location.

---

## 12. UI, audio, accessibility and presentation

### 12.1 Visual language

The visual target is a cinematic, photorealistic-direction 3D world with warm natural lighting, detailed but readable environments, believable character proportions, expressive facial animation, realistic material response and rich composition. The target must be adapted to Android budgets: art direction, lighting, colour, silhouettes and camera composition create quality; raw polygon count alone does not.

**Reference-image translation rules**
- Treat previously shown screenshots as visual direction only, not assets or proof of existing gameplay.
- Match the intended camera height, world density, lighting mood, character scale, architectural detail and overall polish in original assets.
- Do not copy copyrighted game characters, maps, logos, UI or distinctive protected designs.
- Create a visual target sheet for each major location and character before final asset production.
- First establish a polished vertical slice at target quality; only then expand asset count.

### 12.2 HUD and menus

HUD: unobstructive movement controls, context action, mission objective, compass/minimap, profile/avatar and pause. Menus: profile select, world map, mission journal, inventory, curriculum/learning, teacher/family dashboard, settings and accessibility. Required actions must have visible feedback and work with touch, keyboard in Editor and supported controller input where implemented.

### 12.3 Audio

Original or properly licensed ambient loops, location ambience, UI feedback, NPC voice lines, music themes and accessibility options. Include subtitles for spoken content and separate volume sliders for music, effects and dialogue. Do not rely on streaming audio for core play. Voice acting may be staged by chapter; placeholder lines must be clearly marked during development and replaced before release.

### 12.4 Accessibility

Readable scalable text, high-contrast UI option, colour-independent status indicators, subtitles, adjustable camera sensitivity, remappable touch layout, audio controls, pause-anytime learning tasks and alternatives to precision timing. Do not encode essential meaning only in colour or sound.

---

## 13. Technical architecture and folder structure

Suggested Unity project structure:

```
Assets/
  _Project/
    Art/
      Characters/ Environment/ Props/ Vehicles/ UI/ VFX/
    Audio/
    Data/
      NPCs/ Schedules/ Dialogue/ Missions/ Curriculum/ Items/ Regions/
    Materials/
    Prefabs/
      Player/ NPCs/ Interactables/ Vehicles/ Environment/ UI/
    Scenes/
      Boot/ Menu/ Persistent/ Regions/
    Scripts/
      Core/ Bootstrap/ Player/ Camera/ Interaction/
      World/ Streaming/ Navigation/ Environment/
      NPC/ AI/ Dialogue/ Relationships/
      Story/ Missions/ Choices/
      Maths/ Questions/ Validators/ Curriculum/
      Education/ Profiles/ Dashboards/
      Simulation/ Economy/ Farming/ Transport/ Events/
      Persistence/ UI/ Accessibility/ Audio/ Platform/ Diagnostics/
    Settings/
    Tests/
      EditMode/ PlayMode/ Integration/ Performance/
Packages/
ProjectSettings/
.specify/
specs/
```

### 13.1 Core services

- GameBootstrapper: validates config and starts services.
- ProfileService: local profile lifecycle.
- SaveService: transactional persistence and recovery.
- WorldClockService: deterministic simulation time.
- RegionStreamingService: async load/unload and memory gates.
- NPCSimulationService: schedule and tier manager.
- MissionService: mission state and checkpoints.
- CurriculumService: class/level catalog.
- MathValidationService: deterministic validators.
- AudioService: local audio and settings.
- AccessibilityService: UI/control preferences.
- DiagnosticsService: structured logs and performance markers.

Use dependency injection or explicit service interfaces with test doubles. Avoid global mutable state and direct scene-object references inside save records.

### 13.2 Persistence

Use a reviewed SQLite implementation compatible with the pinned Unity version, Android IL2CPP and ARM64. Confirm licensing and package maintenance before locking it. If no acceptable package passes validation, choose a small versioned local store with atomic writes rather than introducing an unverified dependency.

Tables/entities: Profile, Character, Inventory, MissionState, ObjectiveState, NPCState, RelationshipFlag, WorldEvent, LearningAttempt, TopicMastery, Settings, SaveMetadata. Use stable IDs, schema versions, transactions, migrations, integrity checks and rotating backups. Test app termination during writes and restore from the last known-good save. No passwords or API secrets in the client database.

### 13.3 Events and module boundaries

Modules communicate through typed interfaces and domain events (e.g., ItemCollected, MissionObjectiveCompleted, NPCScheduleChanged, LearningAttemptRecorded). Do not let UI buttons directly mutate database tables. UI calls application services; services validate; repositories persist; events update presentation.

---

## 14. Testing and release quality system

### 14.1 Required automated tests

- Math validator tests: normal, boundary, invalid, rounding, units and equivalent forms.
- Curriculum data validation: all 45 levels have required fields and valid references.
- NPC schedule tests: time transitions, exceptions, interruptions, recovery and deterministic replay.
- Mission tests: prerequisites, branching, checkpoint, reward exactly once, resume after restart.
- Streaming tests: repeated boundary crossings, duplicate-load prevention, cancellation, unload safety and low-memory recovery.
- Persistence tests: migrations, interrupted write, corruption detection, backup/restore and no duplicate rewards.
- Permissions tests: student/teacher/family access separation.
- Offline tests: cold launch and complete core mission with network disabled.
- UI interaction tests: every visible required button has an action and feedback.
- Performance tests: representative market, school, farm, transport and crowded event scenes.

### 14.2 Manual device test matrix

At minimum, select one minimum-tier Android device, one common mid-tier device and one capable high-tier device. Record exact model, chipset/GPU, RAM, OS, storage and graphics preset. Test:
- Install, first launch, profile creation and tutorial.
- Touch controls, camera, interactions and settings.
- Pause/resume, phone call/app switching and low-storage behaviour.
- Offline play, save, force-close, restart and recovery.
- Region streaming and repeated travel.
- Sustained play long enough to observe thermal changes.
- Audio, subtitles, display scaling and accessibility.
- APK update/install behaviour where supported.

### 14.3 Release gates

A phase is complete only when its acceptance criteria, automated tests and relevant device checks pass. Critical/high defects block progression. Record reproducible steps, logs, build hash, device and fix commit. Rerun affected tests and the regression suite after fixes. A release candidate requires signed-off asset licenses, curriculum review, privacy review, performance evidence, crash-free test evidence and explicit user approval before public release.

---

## 15. Development phases and deliverables

| Phase | Deliverable | Exit gate |
|---|---|---|
| 0. Design lock & toolchain | This blueprint, ADRs, Unity 6.7 LTS patch, device survey, asset rules, Spec Kit checks | Design contradictions resolved; toolchain reproducible |
| 1. Player vertical slice | Boot, profile, player, camera, touch controls, one interactable, pause/save | Playable on physical Android device; controls and lifecycle pass |
| 2. Asempa blockout | Connected district blockout, navigation, first lighting/art target, map | Player can traverse core paths; performance budget established |
| 3. First polished zone | Welcome Square + residential/school slice, original assets, audio and interaction | Visual target achieved on declared device tier |
| 4. Persistence & streaming | Region cells, offline save/load, recovery and content catalog | Repeated transitions and restart tests pass |
| 5. NPC living world | 30 authored data records, schedules, tiered AI, interactions, relationships | Named NPC identity/schedule tests pass; performance remains in budget |
| 6. Story and missions | Main chapter framework, side missions, choices, journals | One chapter end-to-end, save/resume and choice tests pass |
| 7. Mathematics engine | Deterministic validators and 45 Basic 4–6 level data entries | Curriculum review and all validator/data tests pass |
| 8. Life simulation and dashboards | Market, farm, transport, construction, sports, teacher/family views | End-to-end practical missions and permissions pass |
| 9. Content expansion & polish | Remaining district, character animation, voice/audio, accessibility | Content, license and accessibility review passes |
| 10. Optimization & release candidate | Profiling, device matrix, regression, signed candidate | No critical/high defects; device evidence and user release approval |

Phases may overlap only where dependencies are satisfied and tests remain clear. Do not skip a gate because a screenshot looks impressive.

---

## 16. Visual production plan and asset inventory

Create original visual target boards before building final art:
- Overall district mood board and colour script.
- Welcome Square, school, market, farm, builders' yard, sports park, transport junction and riverwalk environment boards.
- Player avatar front/side/back turnarounds and animation reference.
- 30 NPC character sheets, clothing palettes, role props and animation needs.
- Vehicle silhouettes, liveries and interior/exterior views.
- HUD, map, journal, profile and dashboard mockups.
- Lighting/time-of-day comparisons for Performance, Balanced and High presets.

Asset production order:
1. Greybox geometry and scale references.
2. Player rig and locomotion animations.
3. Modular architecture kit and terrain.
4. First-region hero landmarks.
5. NPC base rigs and role-specific clothing.
6. Props, vegetation and signage.
7. Vehicles and route props.
8. Materials, lighting, VFX and audio.
9. LODs, colliders, lightmaps, compression and platform import settings.
10. Asset audit, license record and device performance review.

Do not create all 30 bespoke high-detail character meshes before the player vertical slice and art budget are proven. Build a consistent modular character pipeline, then produce each canonical NPC as a distinct authored appearance using approved modular components. Each named NPC must remain visually identifiable.

---

## 17. Risks, mitigations and explicit non-goals

| Risk | Mitigation |
|---|---|
| Photorealistic target exceeds low-end phone capability | Tiered assets, baked lighting, LOD, culling, adaptive quality and minimum-device gate |
| Too many active NPCs cause CPU spikes | Tiered simulation, concurrency caps, event-driven updates and profiling |
| Large world causes memory pressure | Small streamed cells, local Addressables, budgets and safe unload |
| Scope becomes too large before first playable build | Vertical slice and phase gates; expand only after evidence |
| AI generates incorrect maths or unsafe dialogue | Deterministic validators and authored dialogue as authority |
| Save corruption or lost progress | Transactions, schema migrations, backups and forced-close tests |
| Unclear asset rights | Asset register, license verification and replacement policy |
| Curriculum mismatch | Curriculum mapping and qualified subject review |
| False completion claims | Evidence-based reporting with Editor/device distinction |

**Not first-release requirements:** multiplayer, live online economy, mandatory generative AI, giant continent-scale map, player-operated road traffic, real-money purchases, public chat, or PC/console builds. These are not silently promised.

---

## 18. Definition of “finished”

The game is not finished merely because it opens or has a beautiful title screen. “Finished” means:
- The Android application installs and launches on declared supported devices.
- The first district is genuinely explorable with responsive controls.
- The core NPC roster, schedules and interactions function as specified.
- The Living World Simulation and Dynamic Story Universe have working, testable implementations.
- The approved curriculum is present, reviewed and playable through practical missions.
- Player, teacher and family features included in release work with correct permissions.
- Core play works offline; saves survive restart and recovery tests.
- Visual quality meets the approved reference direction within measured device tiers.
- Every required button and interaction has been tested.
- Automated and physical-device test evidence is recorded.
- No critical/high-severity defect remains open.
- The final APK is reproducibly built, correctly signed and installed/tested.
- The user explicitly approves release distribution.

---

## 19. Governing instruction to every developer and coding agent

**FOLLOW THIS MASTER BLUEPRINT STRICTLY.**

Before changing code, read the project constitution, feature specification, implementation plan, task list and this master design. Use the GitHub Spec Kit workflow in order: constitution → specify → clarify → plan → checklist → tasks → analyze → implement → converge. Do not claim a Spec Kit command ran unless it actually ran.

Implement only work supported by the approved specification. Preserve every approved requirement. Do not invent completed systems, fake screenshots, fake test results, fake assets, fake NPC behaviour, fake device performance or fake APK links. Never replace a functioning system or remove an approved feature without an explicit approved change request.

For every NPC, mission, curriculum level, vehicle, region, button and service, use stable identifiers and data definitions; add automated tests for schedule, state, persistence, permissions and expected behaviour. Every named NPC must follow the authored job, location, route and schedule above, subject only to documented mission interruptions and safe navigation recovery.

Prioritize a real, testable vertical slice, then expand in dependency order. Profile before optimizing; optimize measured bottlenecks; test on physical Android devices; fix defects and rerun affected tests plus regression. Do not call an Editor-only result a device test. Do not call a prototype a finished game.

Keep all work on the approved feature branch. Do not merge to main, deploy, publish a release, or distribute a signed release APK/AAB without the user's explicit approval. If a tool, license, build runner, device or asset is unavailable, report that exact blocker and the work that remains; never pretend it was completed.

**This instruction remains active for the entire project. The blueprint is the source of truth until the user explicitly approves a versioned amendment.**
