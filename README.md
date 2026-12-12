# RED SHADOW — FREE FIRE EDITION (iOS)

Standalone iPhone training companion prototype. It does **not** connect to Free Fire,
read or modify its memory, inject code, automate gameplay, or bypass anti-cheat.

## What's included
- Dark premium red/black SwiftUI dashboard
- Free Fire-only product identity
- Working in-app reaction/aim practice mini-game
- Sensitivity notes saved locally on the iPhone
- Local training session and hit statistics
- GitHub Actions workflow for an iOS Simulator build
- Separate optional Ad Hoc IPA signing workflow

## Important: signed IPA requirements
A signed IPA cannot be created from source code alone. You need:
1. Apple Developer Program membership.
2. An Apple Distribution certificate exported as a `.p12`.
3. An Ad Hoc provisioning profile for this app's Bundle ID.
4. The UDID of the iPhone added to that profile.
5. Your Apple Team ID and the certificate password.

Ad Hoc installation is limited to devices registered in the provisioning profile.
Do not send certificate files or passwords in chat. Store them only as encrypted
GitHub Actions repository secrets.

## Step A — create a new GitHub repository
Create a **new** repository named `RED-SHADOW-FREE-FIRE`. Keep it separate from
the earlier RED-SHADOW repository.

## Step B — upload the project from iPhone
1. Download and extract `RED-SHADOW-FREE-FIRE.zip` in the iPhone Files app.
2. Open the new GitHub repository in Safari.
3. Upload the extracted contents to the repository root, preserving folders.
4. Confirm these paths exist:
   - `project.yml`
   - `RED-SHADOW/`
   - `.github/workflows/ios-simulator.yml`
   - `.github/workflows/ios-ad-hoc-ipa.yml`

If GitHub mobile makes uploading folders difficult, use GitHub's web upload page
in Safari and upload the contents while preserving the folder hierarchy. Do not
upload only the ZIP archive.

## Step C — verify that the app compiles
1. Open the repository's **Actions** tab.
2. Select **RED SHADOW — iOS Simulator Build**.
3. Tap **Run workflow**.
4. When complete, download the `RED-SHADOW-Simulator-App` artifact.

The Simulator artifact is for compile verification; it cannot be installed on a
physical iPhone.

## Step D — prepare Ad Hoc signing
On an Apple Developer account:
1. Register your iPhone UDID.
2. Create an App ID with Bundle ID `com.redshadow.freefire`.
3. Create an Apple Distribution certificate.
4. Export the certificate and private key together as a password-protected `.p12`.
5. Create an **Ad Hoc** provisioning profile for that App ID and registered iPhone.
6. Download the profile.

Convert both files to Base64. On a trusted computer, for example:
```bash
base64 -i distribution.p12 | pbcopy
base64 -i profile.mobileprovision | pbcopy
```
On iPhone, use a trusted local Base64 encoder if needed. Never upload these files
to a public repository or paste their contents into chat.

In GitHub, open **Settings → Secrets and variables → Actions → New repository secret**
and create these secrets:
- `IOS_CERTIFICATE_BASE64` — Base64 contents of the `.p12`
- `IOS_CERTIFICATE_PASSWORD` — password used for the `.p12`
- `IOS_PROVISIONING_PROFILE_BASE64` — Base64 contents of the Ad Hoc profile
- `IOS_TEAM_ID` — your 10-character Apple Team ID

## Step E — generate the signed IPA
1. Open **Actions**.
2. Select **RED SHADOW — Signed Ad Hoc IPA**.
3. Tap **Run workflow**.
4. Download the `RED-SHADOW-AdHoc-IPA` artifact if the workflow succeeds.

Install the IPA using a supported signing/distribution method such as Apple
Configurator on a Mac or an appropriate trusted device-installation service.
The registered-device restriction still applies.

## If you do not have an Apple Developer membership
You can still compile the Simulator version in GitHub Actions. You cannot use this
workflow to produce a properly signed Ad Hoc IPA without valid Apple signing assets.

## Local build (Mac required)
Install Xcode and XcodeGen:
```bash
brew install xcodegen
xcodegen generate
xcodebuild -project RED-SHADOW-FREE-FIRE.xcodeproj \
  -scheme RED-SHADOW-FREE-FIRE \
  -destination 'generic/platform=iOS Simulator' \
  CODE_SIGNING_ALLOWED=NO build
```
