# Java Executor architecture

Java Executor is a native x64 Notepad++ plugin. The plugin is written in Rust and exposes the Notepad++ plugin entry points from a Windows DLL. It uses Win32 controls for the dockable console and starts the JDK tools as child processes.

## Main components

### Notepad++ integration

`src/lib.rs` implements the plugin entry points, registers the plugin commands, creates the dockable console, handles Notepad++ notifications, and applies the console theme. The dock panel uses Notepad++'s docking API and can follow the host light/dark appearance or use a manual theme override.

### Console interface

The console is a native dockable panel. Its toolbar provides Compile, Compile && Run, Run, Insert Template, Clear, Stop, and Source. The output uses a Rich Edit control so compiler diagnostics and program output can have separate colors. The standard-input composer is a larger multiline edit control with a drawn placeholder, automatic focus while Java stdin is available, Enter-to-send behavior, and Shift+Enter for a line break.

Ctrl+mouse wheel over the output or input area scales the console fonts and the input composer height together. Input and Send are disabled when there is no Java runtime process accepting stdin. The Enter key is consumed by the input control subclass so it does not trigger the Windows default-button alert sound.

### Settings

Settings are stored in `%APPDATA%\\JavaExecutor\\settings.ini`. The settings loader supports JDK location, extra classpath, `javac` arguments, JVM arguments, program arguments, Java release, working directory, environment variables, template style, console theme, and automatic clearing of previous output.

### Build and execution

The plugin resolves `java.exe` and `javac.exe` from the configured JDK, `JAVA_HOME`, or `PATH`. It snapshots the current editor buffer, writes the source to a per-file cache, and launches the Java tools directly with `std::process::Command`. It does not invoke `cmd.exe` or PowerShell to execute Java.

A worker thread performs compilation and process management so the Notepad++ UI thread remains available. Standard output and standard error are read independently and posted back to the console. Runtime stdin is kept in a shared writer while the Java process is alive. Stop requests terminate the active child process.

## Source layout

| Path | Purpose |
| --- | --- |
| `src/lib.rs` | Plugin entry points, native controls, process execution, settings, and tests |
| `build.rs` | Windows DLL version and product metadata |
| `scripts/build.ps1` | Rust test and release build |
| `scripts/install.ps1` | Local Notepad++ plugin installation |
| `scripts/package.ps1` | Release ZIP, SHA-256, and Plugin List metadata generation |
| `.github/workflows/windows.yml` | Windows CI build and test |
| `.github/workflows/release.yml` | Tagged GitHub release workflow |
| `plugin-list/` | Notepad++ Plugin List submission notes and PR template |
| `examples/` | Java smoke-test source |

## Plugin commands and shortcuts

The registered Plugin Commands are Compile, Compile && Run, Run, Open Java Console, Open Settings, Theme, and Clear Console. Clear Console is a separate Plugins-menu command so Notepad++ can expose its shortcut through Shortcut Mapper. The console toolbar also has a Clear button.

| Command | Default shortcut |
| --- | --- |
| Compile | Shift+F8 |
| Compile && Run | Shift+F10 |
| Run | Ctrl+Shift+E |
| Open Java Console | Shift+F12 |
| Clear Console | Ctrl+Shift+X |

Users can remap plugin commands under Settings → Shortcut Mapper → Plugin Commands.

## Current scope

The release targets 64-bit Windows and 64-bit Notepad++ only. It runs individual Java source files and supports manually configured dependencies through the extra classpath setting. Automatic Maven and Gradle project model discovery is outside the current scope.
