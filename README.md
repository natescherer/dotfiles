# README

This repository contains my personal dotfiles for synchronization via [chezmoi](https://www.chezmoi.io).

Where possible, each configuration is set up to work for Linux 🐧, macOS 26+ 🍎,
and Windows 11 🪟. (OS compatibility for each product is indicated with emoji.)

Feel free to use anything here according to your needs!

Currently managed:

- [AWS CLI](https://aws.amazon.com/cli/) 🐧 🍎 🪟
  - Notes
    - `~/.aws` still holds caches and history, whose paths the CLI hardcodes
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- [Bitwarden](https://bitwarden.com/) 🐧 🍎 🪟
  - Notes
    - The desktop app's SSH agent serves keys; enable it in the app's settings. On Windows it listens on OpenSSH's named pipe, so it needs no config file
    - The socket path depends on how each platform installs the app: the Mac App Store app (which bundles the Safari extension), the Ubuntu snap, or the NixOS package
  - Config Files
    - [chezmoi/.chezmoitemplates/bitwarden-ssh-agent-sock](chezmoi/.chezmoitemplates/bitwarden-ssh-agent-sock)
    - [chezmoi/dot_zshenv.tmpl](chezmoi/dot_zshenv.tmpl)
    - [chezmoi/dot_ssh/config.tmpl](chezmoi/dot_ssh/config.tmpl)
- [Cargo](https://github.com/rust-lang/cargo) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- [Claude](https://claude.com/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/claude/CLAUDE.md.tmpl](chezmoi/dot_config/claude/CLAUDE.md.tmpl)
    - [chezmoi/.chezmoitemplates/claude/settings.json](chezmoi/.chezmoitemplates/claude/settings.json)
    - [chezmoi/dot_config/claude/settings.json.tmpl](chezmoi/dot_config/claude/settings.json.tmpl)
- [Clocker](https://abhishekbanthia.com/clocker/) 🍎
  - Notes
    - Configuration is imported via script [chezmoi/.chezmoiscripts/31-macos/run_onchange_defaults-importer.sh.tmpl](chezmoi/.chezmoiscripts/31-macos/run_onchange_defaults-importer.sh.tmpl)
  - Config Files
    - [chezmoi/.scriptdata/macos-defaults/com.abhishek.Clocker.plist](chezmoi/.scriptdata/macos-defaults/com.abhishek.Clocker.plist)
      - Note this is a non-editable binary file, made via `defaults export com.abhishek.Clocker com.abhishek.Clocker.plist`
- [Delta](https://github.com/dandavison/delta) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/git/config.tmpl](chezmoi/dot_config/git/config.tmpl)
    - [chezmoi/.chezmoi.yaml.tmpl](chezmoi/.chezmoi.yaml.tmpl)
- [fzf](https://github.com/junegunn/fzf) 🐧 🍎
  - Config Files
    - [chezmoi/dot_config/zsh/dot_zshrc.tmpl](chezmoi/dot_config/zsh/dot_zshrc.tmpl)
- [Ghostty](https://ghostty.org/) 🐧 🍎
  - Notes
    - Notification permissions are pre-granted via a configuration profile, since macOS has no supported way to grant them silently. Installed via script [chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_profiles-importer.sh.tmpl](chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_profiles-importer.sh.tmpl)
  - Config Files
    - [chezmoi/dot_config/ghostty/config.tmpl](chezmoi/dot_config/ghostty/config.tmpl)
    - [chezmoi/.scriptdata/macos-profiles/notifications.mobileconfig](chezmoi/.scriptdata/macos-profiles/notifications.mobileconfig)
- [Git](https://git-scm.com/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/git/config.tmpl](chezmoi/dot_config/git/config.tmpl)
    - [chezmoi/dot_config/git/ignore](chezmoi/dot_config/git/ignore)
  - Folders
    - [chezmoi/git/gh](chezmoi/git/gh) for GitHub repos
    - [chezmoi/git/azdo](chezmoi/git/azdo) for Azure DevOps repos
- [GitHub CLI](https://cli.github.com/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/gh/config.yml](chezmoi/dot_config/gh/config.yml)
- [GnuPG](https://gnupg.org/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- [Go](https://https://go.dev/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- [Google Cloud CLI](https://cloud.google.com/cli) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
    - [chezmoi/dot_config/gsutil/boto.tmpl](chezmoi/dot_config/gsutil/boto.tmpl)
- [k9s](https://github.com/derailed/k9s) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/k9s/config.yaml.tmpl](chezmoi/dot_config/k9s/config.yaml.tmpl)
- [KDE Plasma](https://kde.org/plasma-desktop/) 🐧
  - Notes
    - NixOS only; configured by [plasma-manager](https://github.com/nix-community/plasma-manager)
  - Config Files
    - [nixos/roles/desktop.nix](nixos/roles/desktop.nix)
- [kubie](https://github.com/sbstp/kubie) 🐧 🍎
  - Config Files
    - [chezmoi/dot_kube/kubie.yaml](chezmoi/dot_kube/kubie.yaml)
- [macOS](https://www.apple.com/macos/) 🍎
  - Config Files
    - [chezmoi/Library/Application Support/ansible-configuration-chezmoi](<chezmoi/Library/Application Support/ansible-configuration-chezmoi>)
    - [chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_after_ansible-configure.sh.tmpl](chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_after_ansible-configure.sh.tmpl)
- [micro](https://micro-editor.github.io/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/micro/settings.json](chezmoi/dot_config/micro/settings.json)
- [mise](https://mise.jdx.dev) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/dot_config/mise/config.toml](chezmoi/dot_config/mise/config.toml)
    - [chezmoi/dot_config/mise/conf.d/tools.toml](chezmoi/dot_config/mise/conf.d/tools.toml)
- [mpm](https://github.com/kdeldycke/meta-package-manager) 🐧 🍎 🪟
  - Notes
    - Upgrade CLI that wraps many package managers, limited by its config to Homebrew formulae and casks on macOS, Homebrew formulae on Linux, and winget on Windows. A LaunchAgent runs `mpm sync` and `mpm outdated` weekly (no privilege escalation; it refreshes package metadata but never installs anything) and posts a notification when updates are pending. Run `mpm sync && mpm outdated` to review them and `mpm upgrade` to install them.
    - LaunchAgents are (re)loaded by [chezmoi/.chezmoiscripts/31-macos/run_onchange_after_launchagents-loader.sh.tmpl](chezmoi/.chezmoiscripts/31-macos/run_onchange_after_launchagents-loader.sh.tmpl) whenever their content changes, since launchd otherwise only picks them up at login.
    - Notifications (on every check that finds pending updates or fails) are posted via [terminal-notifier](https://github.com/julienXX/terminal-notifier). Its notification permissions are pre-granted via a configuration profile, since macOS has no supported way to grant them silently. Installed via script [chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_profiles-importer.sh.tmpl](chezmoi/.chezmoiscripts/30-macos-osconfig/run_onchange_profiles-importer.sh.tmpl)
    - On Windows, mpm isn't in the winget catalog, so its standalone release binary is downloaded to `~/bin`. A Scheduled Task registered by the Winget Configuration runs the same check and posts a BurntToast notification.
    - On Ubuntu, a systemd user timer enabled by the Ansible playbook runs the same check and posts a `notify-send` notification.
  - Config Files
    - [chezmoi/.chezmoiexternal.toml.tmpl](chezmoi/.chezmoiexternal.toml.tmpl)
    - [chezmoi/AppData/Local/exact_winget-configuration-chezmoi/3.mpm.a.winget](chezmoi/AppData/Local/exact_winget-configuration-chezmoi/3.mpm.a.winget)
    - [chezmoi/AppData/Local/WindowsWorkstationDSC/mpm-plan.ps1](chezmoi/AppData/Local/WindowsWorkstationDSC/mpm-plan.ps1)
    - [chezmoi/AppData/Roaming/mpm/config.toml](chezmoi/AppData/Roaming/mpm/config.toml)
    - [chezmoi/Library/Application Support/ansible-configuration-chezmoi/group_vars/all/homebrew.a.yml](<chezmoi/Library/Application Support/ansible-configuration-chezmoi/group_vars/all/homebrew.a.yml>)
    - [chezmoi/Library/Application Support/mpm/config.toml](<chezmoi/Library/Application Support/mpm/config.toml>)
    - [chezmoi/Library/LaunchAgents/local.mpm-plan.plist](chezmoi/Library/LaunchAgents/local.mpm-plan.plist)
    - [chezmoi/dot_config/mpm/config.toml](chezmoi/dot_config/mpm/config.toml)
    - [chezmoi/dot_config/systemd/user](chezmoi/dot_config/systemd/user)
    - [chezmoi/dot_local/libexec/executable_mpm-plan.sh](chezmoi/dot_local/libexec/executable_mpm-plan.sh)
    - [chezmoi/.scriptdata/macos-profiles/notifications.mobileconfig](chezmoi/.scriptdata/macos-profiles/notifications.mobileconfig)
- [NixOS](https://nixos.org/) 🐧
  - Notes
    - Installs a KDE Plasma desktop on VMware Workstation and Fusion
    - Develop from the devcontainer, which provides Nix and reads the sops key from Bitwarden through [bwbio](https://github.com/jeanregisser/bitwarden-cli-bio) biometric unlock
  - Config Files
    - [flake.nix](flake.nix)
    - [nixos](nixos)
    - [.devcontainer](.devcontainer)
    - [mise.toml](mise.toml)
- [npm](https://www.npmjs.com/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
    - [chezmoi/dot_config/npm/npmrc](chezmoi/dot_config/npm/npmrc)
- [rustup](https://rustup.rs/) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
- Terminal Color Scheme
  - Applied to Ghostty, Windows Terminal, and Visual Studio Code
  - Generated by [Root Loops](https://rootloops.sh/?sugar=6&colors=9&sogginess=0&flavor=1&fruit=10&milk=0)
- [PowerShell](https://github.com/PowerShell/PowerShell) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/Documents/PowerShell/aliases.ps1.tmpl](chezmoi/Documents/PowerShell/aliases.ps1.tmpl)
    - [chezmoi/Documents/PowerShell/env.ps1.tmpl](chezmoi/Documents/PowerShell/env.ps1.tmpl)
    - [chezmoi/Documents/PowerShell/profile.ps1.tmpl](chezmoi/Documents/PowerShell/profile.ps1.tmpl)
- [PWAsForFirefox](https://pwasforfirefox.filips.si/) 🐧 🍎 🪟
  - Notes
    - Installs the PWA list in [chezmoi/.chezmoidata/pwas.toml](chezmoi/.chezmoidata/pwas.toml) as standalone apps on a separate Firefox runtime with Widevine DRM, in a dedicated `pwas` profile; apps that leave the list are uninstalled
    - Personal machines only, when the OS configuration is applied
    - NixOS declares the same list through Home Manager in [nixos/components/pwas.nix](nixos/components/pwas.nix); Firefox downloads Widevine on first DRM playback
  - Config Files
    - [chezmoi/.chezmoidata/pwas.toml](chezmoi/.chezmoidata/pwas.toml)
    - [chezmoi/AppData/Local/WindowsWorkstationDSC/pwa-install.ps1](chezmoi/AppData/Local/WindowsWorkstationDSC/pwa-install.ps1)
      - Standalone Windows installer, run by [chezmoi/.chezmoiscripts/41-windows-osconfig/run_onchange_after_pwa-install.ps1.tmpl](chezmoi/.chezmoiscripts/41-windows-osconfig/run_onchange_after_pwa-install.ps1.tmpl)
    - [chezmoi/.chezmoitemplates/pwa-install.sh](chezmoi/.chezmoitemplates/pwa-install.sh)
      - macOS and Ubuntu installer, run by the `pwas` role of each Ansible playbook before its Dock pins
- [Sheldon](https://github.com/rossmacarthur/sheldon) 🐧 🍎
  - Config Files
    - [chezmoi/dot_config/sheldon/plugins.toml](chezmoi/dot_config/sheldon/plugins.toml)
- [Starship](https://starship.rs) 🐧 🍎 🪟
  - Config Files
    - [chezmoi/.chezmoidata/env-vars.toml](chezmoi/.chezmoidata/env-vars.toml)
    - [chezmoi/dot_config/starship/config.toml.tmpl](chezmoi/dot_config/starship/config.toml.tmpl)
- [SwiftBar](https://github.com/swiftbar/SwiftBar) 🍎
  - Notes
    - Shows CPU, GPU, RAM, SSD, and network usage as menu bar charts, with exact values in its dropdown
    - The plugin compiles the Swift source on first run (and whenever it changes), so it needs the Xcode Command Line Tools
    - Plugin folder and login item are set by the `app_settings` role of the Ansible playbook
  - Config Files
    - [chezmoi/dot_config/swiftbar/system-stats.swift](chezmoi/dot_config/swiftbar/system-stats.swift)
    - [chezmoi/dot_config/swiftbar/plugins/executable_system-stats.sh.tmpl](chezmoi/dot_config/swiftbar/plugins/executable_system-stats.sh.tmpl)
    - [chezmoi/Library/Application Support/ansible-configuration-chezmoi/roles/app_settings/tasks/main.yml](<chezmoi/Library/Application Support/ansible-configuration-chezmoi/roles/app_settings/tasks/main.yml>)
- [Ubuntu](https://ubuntu.com/desktop) 🐧
  - Notes
    - Ubuntu 26.04 Desktop only; other distros and WSL get dotfiles alone
  - Config Files
    - [chezmoi/dot_local/share/ansible-configuration-chezmoi](chezmoi/dot_local/share/ansible-configuration-chezmoi)
    - [chezmoi/.chezmoiscripts/10-ubuntu-osconfig/run_onchange_after_ansible-configure.sh.tmpl](chezmoi/.chezmoiscripts/10-ubuntu-osconfig/run_onchange_after_ansible-configure.sh.tmpl)
- [VSCodium](https://vscodium.com/) 🐧 🍎 🪟
  - Notes
    - Configured as a single, lightweight general-purpose profile; Visual Studio Code below covers the language-specific IDE profiles, since VSCodium's default Open VSX registry doesn't carry Microsoft's own extensions (Pylance, the Kubernetes tools, etc.)
    - Shares its profile-provisioning data/templates/script with Visual Studio Code below
  - Config Files
    - [chezmoi/.chezmoidata/editors.toml](chezmoi/.chezmoidata/editors.toml)
      - Defines data used to provision profiles (the `[vscodium]` table)
    - [chezmoi/.chezmoitemplates/editors](chezmoi/.chezmoitemplates/editors)
      - Each file in this directory defines the settings for a profile
    - [chezmoi/.chezmoiscripts/90-all-workstation/run_onchange_after_editor-profiles.py.tmpl](chezmoi/.chezmoiscripts/90-all-workstation/run_onchange_after_editor-profiles.py.tmpl)
      - Performs profile provisioning and updating for both editors
- [Visual Studio Code](https://code.visualstudio.com/) 🐧 🍎 🪟
  - Notes
    - Configured to support the syncing of profiles
    - Shares its profile-provisioning data/templates/script with VSCodium above
  - Config Files
    - [chezmoi/.chezmoidata/editors.toml](chezmoi/.chezmoidata/editors.toml)
      - Defines data used to provision profiles (the `[vscode]` table)
    - [chezmoi/.chezmoitemplates/editors](chezmoi/.chezmoitemplates/editors)
      - Each file in this directory defines the settings for a profile
    - [chezmoi/.chezmoiscripts/90-all-workstation/run_onchange_after_editor-profiles.py.tmpl](chezmoi/.chezmoiscripts/90-all-workstation/run_onchange_after_editor-profiles.py.tmpl)
      - Performs profile provisioning and updating for both editors
- [VMware Workstation](https://www.vmware.com/products/workstation-pro.html) 🪟
  - Notes
    - VMware stores its session state in the same INI file as its settings, so needed settings are patched in-place via script
  - Config Files
    - [chezmoi/.chezmoidata/windows-ini-patches.toml](chezmoi/.chezmoidata/windows-ini-patches.toml)
- [Windows](https://windows.com) 🪟
  - Config Files
    - [chezmoi/dot_wslconfig](chezmoi/dot_wslconfig)
    - [chezmoi/AppData/Local/exact_winget-configuration-chezmoi](chezmoi/AppData/Local/exact_winget-configuration-chezmoi)
      - Files under this folder are part of a Winget Configuration used to declaratively configure Windows workstatesion <!-- rumdl-disable-line MD013 -->
- [Windows Terminal](https://apps.microsoft.com/detail/9n0dx20hk701) 🪟
  - Config Files
    - [chezmoi/AppData/Local/Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json](chezmoi/AppData/Local/Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json)
- [Zsh](https://www.zsh.org/) 🐧 🍎
  - Config Files
    - [chezmoi/dot_config/zsh/dot_zsh-aliases.tmpl](chezmoi/dot_config/zsh/dot_zsh-aliases.tmpl)
    - [chezmoi/dot_config/zsh/dot_zshrc.tmpl](chezmoi/dot_config/zsh/dot_zshrc.tmpl)
    - [chezmoi/dot_zshenv.tmpl](chezmoi/dot_zshenv.tmpl)

## Overrides

Two optional layers extend this config without editing the files it manages:

- **`.internal`**: settings a team shares, supplied by a separate, private chezmoi repo
- **`.local`**: settings for one user or machine, written by hand

Local overrides internal, and internal overrides this repo. This repo never
creates, changes, or deletes the files below.

| Files | Notes |
| --- | --- |
| `~/.config/zsh/.zshenv.{internal,local}` | Environment variables, for every Zsh process including scripts; `export` each one |
| `~/.config/zsh/.zsh-aliases.{internal,local}` | Zsh aliases |
| `~/.config/zsh/.zshrc.{internal,local}` | Interactive Zsh config, loaded after the same layer's aliases |
| `Documents\PowerShell\aliases.{internal,local}.ps1` | PowerShell aliases |
| `Documents\PowerShell\profile.{internal,local}.ps1` | PowerShell config, loaded after the same layer's aliases |
| `~/.config/git/config.{internal,local}` | Git config |
| `~/.ssh/config.{internal,local}` | SSH config, on Linux and macOS |
| `~/.config/claude/settings.{internal,local}.json` | Claude Code settings, applied by `chezmoi apply`; lists combine instead of overriding |
| `~/.config/claude/rules/{internal,local}.md` | Claude Code instructions, loaded alongside `CLAUDE.md`; neither layer overrides the other |
| `~/.config/chezmoi-overlays/editors.{internal,local}.jsonc` | Visual Studio Code and VSCodium settings and extensions, applied by `chezmoi apply` |

The editor files use this format, where every key is optional:

```jsonc
{
  "vscode": { // Or "vscodium"
    // For every profile, except that VS Code's Default profile skips the extensions
    "settings": { "http.proxy": "http://proxy.example.com:8080" },
    "extensions": ["example.extension"],
    // For one profile
    "profiles": {
      "Python": {
        "settings": { "editor.rulers": [100] },
        "extensions": []
      }
    }
  }
}
```

Objects merge key by key; any other value, arrays included, replaces the one it
overrides.

## Loading this Config

- [Devcontainers](docs/setup/devcontainer.md) 🐧
- [macOS](docs/setup/macos.md) 🍎
- [NixOS](docs/setup/nixos.md) 🐧
- [Ubuntu](docs/setup/ubuntu.md) 🐧
- [Linux Servers and WSL](docs/setup/linux.md) 🐧
- [Windows](docs/setup/windows.md) 🪟
