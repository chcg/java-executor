# Java Executor — Notepad++ Plugin List submission

Add Java Executor to the 64-bit Notepad++ Plugin List.

- Plugin: Java Executor
- Author: its-xths
- Source: https://github.com/its-xths/java-executor
- Architecture: x64
- Version: 1.0.2
- Notepad++ compatibility: 8.4.3 and newer

The entry was generated from the release package by `scripts/package.ps1`. Its `id` is the SHA-256 fingerprint of the exact downloadable ZIP, and the release ZIP contains `JavaExecutor.dll` at its root.

Validation performed before submission:

- [ ] GitHub Release asset downloads successfully.
- [ ] ZIP contains `JavaExecutor.dll` at its root.
- [ ] DLL file version is `1.0.2.0`.
- [ ] Plugin List `id` matches the SHA-256 of the release ZIP.
- [ ] `folder-name` and DLL basename both equal `JavaExecutor`.
- [ ] Plugin loads in the matching x64 Notepad++ build.
- [ ] Plugin Admin listing, install, remove, and update are tested using the debug procedure in the Notepad++ manual.

Only `src/pl.x64.json` is changed by this PR. No x86 or ARM64 package is included in this release.
