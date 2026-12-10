# NeuralIDE Windows v51 preview

Download `NeuralIDE-Windows-x64-v51-0de2dc58.zip`, extract it to a folder you keep,
close the previous PC window and run `NeuralIDE-Windows-x64-Preview.exe`.
Python and Git are not required to run this packaged app. Start/resume setup checks
saved locations and downloads reviewed models fitting measured device resources.

Exact application source: `0de2dc589647b0357a876c0a7edc46304e108066`.
ZIP SHA-256: `cc839ccf53c838ec865cab85c6ae986faadf36e6e67b53d04be60beb70320afe`.
EXE SHA-256: `7d5dac639a97f0ce0412ecb2b325e2f3e666f65e66fc4d7dbc97d8778b965929`.

Built with the maintained Windows builder, Windows CPython3.12.10 and Wine11 on
Linux.228 required tests passed,6skipped. Actual packaged EXE headless source/version
and Tk GUI startup/normal close verified under Wine. The native backend extracted
from this exact EXE loaded/initialized using packaged genuine Microsoft runtimes.
Real GGUF inference and physical Windows PC acceptance remain unverified.
Unsigned preview; receipt/checksums do not assert publisher authentication.

This branch contains compiled Windows delivery files only. No owner wallet,
private keys, model weights or full private source archive is included. Android
and Render have separate package/deployment gates; macOS build is deferred.
This direct-download preview is provided through the existing binary repository
because the cloud release-asset upload endpoint returns HTTP401. It does not
publish the Android draft or change the existing in-app Android update feed.
