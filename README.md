# LEO-HACKS

A collection of practical learning and productivity tools for Termux on Android.

## Installation

Run this command in Termux:

    curl -fsSL https://raw.githubusercontent.com/leo-hacks/LEO-HACKS/main/install-online.sh | bash

## Available Commands

| Command | Description |
|---|---|
| Leo-hacks | Open the main toolkit menu |
| leohelp | Display all available commands |
| leolab | Cybersecurity learning lab |
| leopython | Beginner Python learning lab |
| leorun | Python project runner |
| projectctl | Personal project manager |
| leodiag | System diagnostics |
| leoauto | Automation and reports |
| leotheme | Terminal theme manager |
| leo-backup | Personal folder backup manager |
| leo-on | Set toolkit status to enabled |
| leo-off | Set toolkit status to disabled |
| leo-status | View toolkit status |
| leo-version | Display installed version |
| leo-check | Check GitHub for updates |
| leo-update | Download and install updates |

## Updating

Check for updates:

    leo-check

Install an available update:

    leo-update

## Uninstalling

Run this command in Termux:

    leo-uninstall

Your Termux installation and personal projects will remain.

## Storage Locations

- Backups: ~/LEO-HACKS-BACKUPS
- Projects: ~/LEO-PROJECTS
- Reports: ~/LEO-HACKS-REPORTS

## Requirements

- Termux on Android
- Internet connection for installation and updates
- Python for Python learning and project tools

## Privacy and Safety

- Existing shell configuration is preserved.
- The installer does not automatically modify .zshrc or .bashrc.
- Toolkit commands operate within the current Termux user's environment.
- Never publish passwords, API keys, private databases or personal credentials.
- Backups are stored locally unless the user moves them elsewhere.

## Important Notes

- leo-on and leo-off only change a saved toolkit status flag.
- Theme selection saves a preference; it does not automatically modify shell startup settings.
- Some features require an internet connection.

## Repository

https://github.com/leo-hacks/LEO-HACKS

## Version

Current package version: 1.0.2
