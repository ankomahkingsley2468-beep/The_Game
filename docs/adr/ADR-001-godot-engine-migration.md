# ADR-001: Migrate Ultimate Maths Adventure from Unity to Godot

- Status: Approved
- Date: 2026-12-21
- Decision owner: Project owner
- Supersedes: Unity 6.7 LTS + URP engine baseline in the original blueprint

## Context
The Unity implementation is blocked by the need for a Unity licence activation file in hosted CI. The project owner explicitly selected Godot 4 to avoid that dependency and authorized migration while preserving all approved game requirements.

## Decision
Use Godot 4.8.0 stable (release tag 4.8-stable) with GDScript as the primary runtime language. Target Android first, use offline-first architecture, and validate Mobile and Compatibility rendering on representative devices. Do not make the game depend on C#/.NET Android support.

## Preservation requirements
Preserve the approved Android-first third-person open-world adventure; photorealistic-but-scalable art direction; Basic 4–6 curriculum with 15 levels each; school/family/student/teacher profiles; Living World Simulation; Dynamic Story Universe; 30 named NPC identities and intended occupations/schedules; practical story-based maths; offline gameplay and saves; region streaming; accessibility; age-appropriate non-violent play; and performance targets of 30 FPS baseline and 60 FPS on capable devices.

## Migration rules
1. Keep the Unity foundation branch unchanged as a recovery/reference branch.
2. Perform all Godot work on `feature/ultimate-maths-adventure-godot`.
3. Translate behavior and data deliberately; do not mechanically translate Unity APIs.
4. Preserve canonical game design and content. Engine-specific implementation details may change.
5. Do not claim a feature works until it passes the relevant tests.
6. Do not merge to main, publish, or distribute a release without separate explicit approval.

## Consequences
Godot removes the Unity licence-secret requirement. Unity-specific scripts and editor tooling must be rewritten. The project needs Godot Android export templates and Android build tooling, but no Unity activation file. Cross-engine asset exchange may use glTF/GLB and open formats after material/animation validation.
