# Engineering Research Notes — Android Open-World Game

**Date reviewed:** 2026-12-21  
**Purpose:** Translate current Android game-development guidance into testable design decisions. This is platform research, not proof that the game has been implemented or benchmarked.

## Adopted practices

### Stable frame pacing, not peak FPS
Measure frame-time consistency and target an appropriate 30/60 FPS tier per device. Enable optimized frame pacing where supported. Record frame-time distributions in representative gameplay scenes.

### Profile on physical devices and during sustained play
Use Unity Profiler, Perfetto/system tracing and Android GPU Inspector. Profile movement, NPC density, marketplace activity, region transitions and long sessions—not only menus or idle scenes. Record CPU, GPU, memory, load time, thermal drift, battery and touch latency.

### Thermal-aware quality scaling
Evaluate Android Dynamic Performance Framework signals. When a device reports sustained thermal pressure, gracefully reduce selected workloads (render scale, shadow distance, foliage density, effects, NPC simulation radius or target frame rate) while preserving input responsiveness and game correctness.

### Memory-pressure response
Evaluate Memory Advice API or an equivalent signal. Trim nonessential caches and object pools, unload distant region assets safely, and preserve the active player's state. Test low-memory recovery and repeated region transitions.

### World and asset budgets
Use additive region streaming, Addressables with local core content, LOD, occlusion culling, GPU instancing, baked lighting where appropriate, texture compression and pooled transient effects. Keep the initial playable region intentionally bounded and visually cohesive.

### Optional fleet telemetry
Android Performance Tuner can correlate frame-time and loading data with device/scene/quality settings when distributed through Google Play. Treat it as optional future telemetry, not a dependency for offline play.

## Sources

- Android Developers, [Unity game development and profiling](https://developer.android.com/games/engines/unity/start-in-unity): profile on target devices and in sustained mode; monitor memory and use Unity Profiler/Android GPU Inspector.
- Android Developers, [Android game optimization](https://developer.android.com/games/optimize/overview): AGI, Android Performance Tuner, ADPF, Memory Advice API, Perfetto and other optimization tools.
- Android Developers, [Android Performance Tuner for Unity](https://developer.android.com/games/sdk/performance-tuner/unity): frame-time consistency and fidelity parameters.
- Android Developers, [Frame Pacing library](https://developer.android.com/games/sdk/frame-pacing): synchronize frame presentation with display refresh.
- Android Developers, [Android optimization guidance](https://developer.android.com/games/optimize): load-time, frame consistency, thermal and touch-to-display considerations.

## Validation caveat
These practices are design inputs. Each integration must be checked for current Unity/package compatibility and measured on the actual supported Android device matrix before it is called complete.
