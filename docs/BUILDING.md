# Android Development Build Setup

## Build workflow
The workflow `.github/workflows/unity-android-prototype.yml` runs on pushes to the project feature branch and on manual dispatch. It runs Unity EditMode tests, then creates a development APK at:

`Builds/Android/UltimateMathsAdventure-Prototype.apk`

The workflow uses Unity 6000.6.12f1 and GameCI. It does not merge, publish, or deploy.

## Required repository secret
A valid Unity Editor license activation file must be added to the repository's GitHub Actions secrets under the exact name:

`UNITY_LICENSE`

The secret must contain the license file content required by GameCI. Never commit a license file, access token, password, or keystore to the repository. Use the Unity license terms that apply to the account. A build cannot run successfully until the secret is available to the workflow.

## Build type and signing
The current workflow is intended only for a development prototype. It does not configure a production signing key, release keystore, Play App Signing, or distribution channel. A development APK must not be represented as the final release. Production signing is a separate controlled task requiring the user's explicit release approval.

## Current known verification boundary
The repository's Unity source has been committed, but this environment has not launched the Unity Editor, resolved packages, compiled C#, generated the scene, run EditMode tests, executed GameCI, or installed the APK on a physical Android device. Those checks must be evidenced by the workflow and device test records before a playable build is claimed.

## Local Editor procedure
1. Install Unity 6000.6.12f1 with Android Build Support, Android SDK & NDK Tools, and OpenJDK.
2. Open the repository root as a Unity project.
3. Wait for Package Manager to resolve URP and Unity Test Framework.
4. In Unity, choose **Ultimate Maths Adventure → Build First Playable District Blockout**.
5. Confirm there are no compiler errors, then enter Play Mode.
6. Test keyboard controls in Editor and touch controls on Android.
7. Run EditMode tests from Test Runner.
8. Build the Android development APK only after those checks pass.

## Prototype limitations
The current first district is a greybox built from Unity primitives. NPCs are temporary capsule placeholders, the market challenge is a single proof-of-concept interaction, and the player uses a temporary GUI control overlay. Final original character models, animations, environment art, authored audio, full curriculum, complete mission system, production save migration, quality tiers and sustained physical-device optimization remain future implementation work.
