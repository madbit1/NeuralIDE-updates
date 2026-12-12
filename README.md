## v57 prepared update

Windows and Linux payloads use source45e92f9ce8e9f975d51da598c348e6318ba2e7cb.
The desktop feed is activated after the same-source, original-signer Android57
APK is published and verified. Existing wallets, identities, models and chats
remain local. These development packages do not activate production NYDX.

## Desktop1.55.1 — installer update path

Use INSTALL_NEURALIDE_DESKTOP_WINDOWS.ps1 on Windows or
INSTALL_NEURALIDE_DESKTOP_LINUX.sh on Linux for the one-time bootstrap. These
verify the immutable executable hash, keep existing application data, and add a
NeuralIDE Desktop application shortcut. Close older v54/v55 windows and use the
new shortcut. The native app now checks on startup and provides App updates >
Check for updates > Download and install > Restart to finish. Unsent drafts and
existing model/wallet/node/chat paths survive the restart. No privileged install,
Python install on Windows, model re-download or Android/Termux rebuild is required.

Android remains the existing published1.55.0/build55. Render55/protocol1 remains
compatible. Mac native build unavailable. Desktop binaries are review builds;
physical owner-device installation/automatic update acceptance is not claimed.
This update does not train conversational weights or activate network rewards.

## Android55 PUBLIC and matching three-device installer

Android55/ad9f37a6 is published through the normal in-app updater. The exact
anonymous legacy50/current10 feeds select55; actual download/signature/source/
version/plugin asset/DEX classes/native library independently verified.
Canonical APK SHA2563dfc25ecf516a12249adaa15083c9a942d8f1daf29168455a8d55169bdbe880e.
[Official Android update](https://github.com/madbit1/NeuralIDE-updates/releases/download/android-v55/NeuralIDE_v55_Update.apk).

[Android/Windows/Linux installer](NeuralIDE-Multidevice-v55-ad9f37a6-REVIEW.zip)
([verified hashes and scope](NeuralIDE-Multidevice-v55-ad9f37a6-REVIEW.json)).
Includes all three verified native packages from ad9f37a6; Mac is explicitly
excluded and the four-device default gate remains strict. Extract the bundle and
use START_HERE.html/INSTALL_NEURALIDE.cmd/INSTALL_NEURALIDE.sh as appropriate.
The Android installer opens the existing signed APK for user-controlled Android
installation. The Windows/Linux desktop packages remain review builds. Physical
installation/acceptance and shared learning/student/recovery/rewards remain separate.
The exact generic Android APK and independent provenance receipt are under
[v55-ad9f37a6](v55-ad9f37a6). They are copied bytes, not a new build or signing.

## v55 review — Plugins and learning displays

Source `ad9f37a6eb766ef55b90eafa771d62e81ecde6f2`, version1.55.0.

- [Windows x64 ZIP](NeuralIDE-Windows-x64-v55-ad9f37a6-REVIEW.zip)
- [Linux x64 archive](NeuralIDE-Linux-x64-v55-ad9f37a6-REVIEW.tar.gz)
- [Windows/Linux scoped installer](NeuralIDE-Desktop-Installer-v55-ad9f37a6-REVIEW.zip)
- [Build and package hashes](NeuralIDE-v55-ad9f37a6-REVIEW.json)
- [Installer verification and exclusions](NeuralIDE-Desktop-Installer-v55-ad9f37a6-REVIEW.json)

Close the old window, extract and run. Existing data/models are reused. Plugins
search/filter/install/menu tools prepare reviewable chat drafts. Learning labels
separate verified facts from diagnostic test entries and unchanged model weights.
Both actual executables passed real local model/plugin/signed task/Stop checks;
Windows GUI and setup/restart passed under Wine, not a physical PC. Final source
492unittest+4pytest PASS. No owner data or model weights included. Desktop packages
are review builds without production publisher signing. Linux host compatibility
is not universal. This installer includes only Windows/Linux; Android/Mac are
explicitly absent. Android55 needs its own same-source, established-signer APK
and actual updater publication. Render55 remains bootstrap, without durable
shared AI/training or NYDX. Approved student/recovery/reward gates remain open.

# NeuralIDE Windows v52 learning-evidence PREVIEW

Source: a0b84a232ad2aca695c1dca14f94002789bab5f2.

Extract NeuralIDE-Windows-x64-v52-a0b84a23.zip and open the EXE. Learning -> Open a training evidence file inspects a host-exported JSON report without sharing conversations. This does not train a model or independently authenticate a remote report.

237 builder tests pass, 13 skips. Windows CPython3.12.10/Wine11: actual EXE source/version, visible GUI normal close and packaged native backend initialized. Source GUI evidence-file import checked. No physical Windows or real GGUF inference acceptance. Unsigned preview.

No owner student checkpoint/training host is installed. Windows model-loading/Stop limitation remains unresolved. This is NOT a complete learning-system deployment. Mac build deferred; Android signature/publication separate; Render remains on its existing compatible deployment. No live NYDX or student-serving activation. No owner data, keys, model weights or fixture training reports included.

ZIP SHA256: 67fc1eabef804fc3b3ff5d610a78ffd7c54ea7dd7e759a36006b25a582fe41f7.
