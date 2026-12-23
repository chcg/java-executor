# Notepad++ Plugin List submission

Java Executor v1 targets the 64-bit Notepad++ Plugin List. Once a release asset has been built and verified, `scripts/package.ps1` generates `dist/nppPluginList-entry-x64.json`.

Merge that generated object into the `npp-plugins` array in `src/pl.x64.json` in a fork of [notepad-plus-plus/nppPluginList](https://github.com/notepad-plus-plus/nppPluginList). Do not copy a placeholder hash. The generated `id` is the SHA-256 fingerprint of the exact release ZIP.

The release ZIP must contain `JavaExecutor.dll` at its root. The installed plugin folder and DLL name must both be `JavaExecutor`. Test listing, install, removal, and update in the Plugin Admin debug environment before submitting the pull request.
