# Z33 Space

An offline drawing and design app for Android tablets, growing from flat 2D
vector drawing into 3D and VR-style space drawing — built with Godot 4.

Everything happens on your device. Nothing is uploaded, no account needed.

## Get the app (no computer needed)

Every time the app is updated, a new APK (install file) is built automatically.

**From the Releases page (easiest):**

1. Open this repo's **Releases** page in your tablet browser
   (`github.com/ilostmyshipsname-design/Z33-Space/releases`).
2. Tap the newest release, then tap **Z33Space.apk** to download it.
3. Open the file from your Downloads and install it
   (allow "install from this source" if Android asks once).

**From any change (test builds):** open the repo's **Actions** tab, tap the
newest green run, and download the **Z33Space-APK** artifact.

## For collaborators (AIs and humans)

- `ROADMAP.md` — the build plan and the owner's locked design laws. Read first.
- `docs/guide/HANDOFF.md` — the full decision record from the previous project.
- `docs/guide/SUMMARY.md` — short version of what the owner approved.
- `docs/guide/prototypes/` — HTML mock-ups of the owner's UI ideas.

Do not regress the locked decisions. Do not add cloud/account/tracking layers.
The offline, on-device ruling is the owner's law.

## Technical notes

- Godot 4.4, GL Compatibility renderer (chosen for low-RAM devices).
- Android APK, arm64-v8a, signed with `android/debug.keystore`
  (alias `z33debug`, store password `z33space` — debug-only signing,
  kept stable so updates install over old versions).
- Package name: `com.z33space.app`.
- CI: GitHub Actions builds the APK on every change (`.github/workflows/build-apk.yml`).
