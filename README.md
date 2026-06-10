# ScriptRunner

A simple, lightweight automation tool that scans a `pending` directory for PowerShell (`.ps1`) and Batch (`.bat`, `.cmd`) scripts, executes them, and securely moves them to a `history` archive upon completion.

## Features
- **Drop-and-Go Execution**: Simply drop your scripts into the `pending` folder.
- **Support for PowerShell & Batch**: Automatically handles both `.ps1` and `.bat`/`.cmd` files.
- **Execution History**: Successful scripts are timestamped and moved to the `history` folder.
- **Activity Logging**: All operations, outputs, and exit codes are logged to `execution.log`.
- **Easy Installer**: A simple one-click batch installer provided in the releases.

## Installation

### Via Release Installer (Recommended)
1. Go to the **[Releases](https://github.com/lucasosse/ScriptRunner/releases)** page.
2. Download the `ScriptRunner-Release.zip` file.
3. Extract the ZIP file and run `install.bat`. It will set up ScriptRunner in `C:\Tools\scriptRunner`.

### Manual Setup
1. Clone this repository.
2. Run `run-scripts.bat` once to initialize the `pending` and `history` folders.

## Usage
1. Place the scripts you want to execute inside the `pending` directory.
2. Double-click `run-scripts.bat`.
3. Check the console output or the `execution.log` to see the results.
4. Completed scripts will be automatically moved to the `history` folder with an added timestamp.

## Safety
Make sure to only place trusted scripts in the `pending` folder, as ScriptRunner executes them automatically using your local user privileges.
