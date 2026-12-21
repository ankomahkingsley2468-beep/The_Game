# Ultimate Maths Adventure

An Android-first, offline-first, third-person open-world educational adventure built with Unity 6.7 LTS (6000.6.12f1) and URP.

## Vision
Explore Asempa District, interact with a living community, complete story-driven projects and learn practical mathematics through everyday activities.

## Current implementation status
**Unity project foundation and first playable greybox source scaffold added; not yet compiled or tested in Unity.** The repository now contains the pinned Unity editor version, URP/Test Framework package manifest, player movement and camera scripts, a 30-character NPC data roster and schedule-driven prototype agents, deterministic maths validators, local save/recovery code, an Editor scene builder, and an Android development-build workflow.

The Editor builder creates a blockout scene with a player capsule, follow camera, district landmark placeholders, 30 NPC placeholders and one market maths interaction. This is a greybox implementation scaffold, not the final photorealistic game and not yet a verified playable APK.

## Approved baseline
- Photorealistic visual direction optimized for Android, delivered through URP and scalable quality tiers.
- Streamed open-world regions and third-person touchscreen controls.
- Offline-first core gameplay and local saves.
- Living World Simulation and Dynamic Story Universe.
- School/family/student/teacher profiles.
- Basic 4–6 initial curriculum: 15 levels per class.
- Practical story-driven mathematics, deterministic answer checking.
- Scalable graphics, automated tests and real-device profiling.
- Age-appropriate, non-violent exploration and community missions.

## Spec Kit artifacts
- `.specify/memory/constitution.md`
- `specs/001-open-world-maths-adventure/spec.md`
- `specs/001-open-world-maths-adventure/plan.md`
- `specs/001-open-world-maths-adventure/tasks.md`
- `specs/001-open-world-maths-adventure/MASTER_GAME_DESIGN.md`
- `specs/001-open-world-maths-adventure/checklists/requirements.md`

## Build
The workflow `.github/workflows/unity-android-prototype.yml` runs Unity EditMode tests and builds a development APK on the feature branch. It requires a valid Unity license activation file stored as the GitHub Actions repository secret `UNITY_LICENSE`. No license secret is written to source control. Build setup and current blockers are documented in `docs/BUILDING.md`.

## Development safeguards
Work on `feature/ultimate-maths-adventure-foundation`. Do not merge to `main`, publish a release, or distribute a release APK/AAB without explicit approval. A development prototype APK is not a production release. See the project constitution, master blueprint and specification for acceptance criteria.
