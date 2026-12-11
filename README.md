# utils by [LoboGuardian](https://github.com/LoboGuardian)

## Overview

This repository contains various scripts and configurations for different environments and tasks. The scripts are tailored for users who aim to simplify various setup processes.

## Structure

```plaintext
utils/
│ README.md                      # Main documentation of the repository
| CONTRIBUTING.md                # Guidelines on how to contribute to this repository
| LICENSE                        # License file
├── docs/                             # Documentation
│   ├── nano.md                       # Documentation on Nano configuration
│   ├── add_bashrc.md                 # Instructions for adding to bashrc
│   └── kernel_updater.md             # Guide for kernel updates
│
├── scripts/                          # Scripts and configurations
    ├── clone_repo.sh                 # Script for cloning repositories
    ├── license                        # License file
    ├── nano_settings.sh               # Nano configuration settings
    ├── ssh_config.sh                 # SSH configuration
    ├── windows_mover.bat             # Script to move files on Windows
    ├── github_setting.sh             # GitHub configuration
    ├── ohmyzsh_installer.sh          # Installer for Oh My Zsh
    ├── taiscale_install.sh            # Script for installing Tailscale
    └── zed_install.sh                # Script for installing Zed

```

## Structure Explanation:
**docs/**: A directory dedicated to project documentation. This is where all files related to instructions, guides, and any additional information that is useful to users of the repository can be included.

**scripts/**: A directory dedicated to all scripts and configurations. This allows for easy location of scripts according to their purpose.

## Getting Started
To use the scripts in this repository:

Clone the repository:

```bash
git clone https://github.com/LoboGuardian/utils.git
```

Navigate into the directory:

```bash
cd utils
```

Review the documentation in the docs directory for detailed usage instructions.

## Updaters

`scripts/updaters/` holds tools that keep software outside the package
manager current, without root.

| Tool | What it updates |
|------|-----------------|
| `appimage-update` | AppImages in `$HOME`, one `.conf` per app in `~/.config/appimage-updater/`. Follows a direct URL or an electron-builder `latest-linux.yml` feed, validates every download (length, ELF and AppImage magic, a real `--appimage-version` run, sha512/sha256), swaps atomically with a `.prev` backup and refuses downgrades. |

Install a tool into your `PATH` and read its options:

```bash
install -m 755 scripts/updaters/appimage-update ~/.local/bin/appimage-update
appimage-update --help
```

A minimal `.conf`, for an app whose releases come with a
`latest-linux.yml` feed:

```bash
NAME="Responsively"
FEED_URL="https://github.com/responsively-org/responsively-app-releases/releases/latest/download/latest-linux.yml"
DEST="$HOME/.local/bin/ResponsivelyApp.AppImage"
```

## License
[LICENSE](LICENSE)

## Contributing
Please refer to the [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute to this repository.
