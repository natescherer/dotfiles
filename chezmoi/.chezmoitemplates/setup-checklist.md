{{- $os := .chezmoi.os -}}
{{- $sep := "/" }}{{ if eq $os "windows" }}{{ $sep = "\\" }}{{ end -}}
{{- $isNixos := .isNixos -}}
{{- $isPersonal := .isPersonal -}}
# {{ if $isNixos }}NixOS{{ else }}{{ get (dict "darwin" "macOS" "linux" "Ubuntu" "windows" "Windows") $os }}{{ end }} Setup Checklist

Manual steps that {{ if eq $os "windows" }}WinGet Configuration{{ else if $isNixos }}the Nix flake{{ else }}the Ansible playbook{{ end }} can't handle by itself. Check items off as you go; this
file is only written once.

## Finish Applying

- [ ] Reboot to ensure all settings have taken effect

## Manual Installs
{{ if ne $os "linux" }}
- [ ] [VMware](https://archive.org/download/vmwareworkstationarchive/)
{{- end }}
- [ ] [Home Printer Drivers](https://epson.com/Support/Printers/All-In-Ones/ET-Series/Epson-ET-8500/s/SPT_C11CJ20201)
{{- if eq $os "linux" }}
- No Linux build: AnyList, Paprika (use their web apps)
{{- end }}

{{ if not $isNixos -}}
## Settings
{{ if eq $os "darwin" }}
### Settings.app

- **Wi-FI**
  - [ ] Turn off Private Wi-Fi address for home network
- **Bluetooth**
  - [ ] Pair devices
- **Menu Bar**:
  - [ ] Enable `Show menu bar background`
- **Touch ID & Password**
  - [ ] Enroll a fingerprint.

### Finder

- **Sidebar**
  - [ ] Uncheck `Shared`,
  - [ ] Uncheck `iCloud Drive`
  - [ ] Uncheck `AirDrop`
  - [ ] Uncheck `Bonjour computers`
  - [ ] Uncheck `Connected servers`
{{- else if eq $os "windows" }}
- [ ] Activate Windows

### Settings App

- System
  - Display
    - [ ] Night Light
    - [ ] Use HDR
  - Sound
    - [ ] Disable devices you don't plan on using
  - Power
    - [ ] Power Mode
    - [ ] Power & sleep button controls
- Network & internet
  - [ ] Change network connection to private for home network
- Personalization
  - [ ] Background
  - Colors
    - [ ] Accent color
  - [ ] Dynamic Lighting
  - [ ] Lock screen
  - [ ] Start

### Control Panel

- ncpa.cpl
  - [ ] Disable unneeded connections
{{- else }}
- **Privacy & Security > Location**
  - [ ] Turn on Location Services, so the time zone can be set automatically
- **Bluetooth**
  - [ ] Pair devices
- **System > Users**
  - [ ] Enroll a fingerprint
{{- end }}

{{ end -}}
## Login and Setup

{{ if not $isNixos -}}
- [ ] Docker Desktop
  - [ ] Ensure socket is enabled
{{ end -}}
{{ if $isPersonal -}}
- [ ] Bitwarden Desktop
  - [ ] Start automatically on login
  - [ ] Set unlock mode
  - [ ] Enable SSH Agent
  - [ ] Turn on "Unlock with system authentication" and "Allow browser integration", which bwbio needs
- [ ] Bitwarden CLI
  - [ ] Log in with `bw login --apikey`, using the API key from the web vault (Settings > Security > Keys)
{{ end -}}
- [ ] Firefox
{{- if $isPersonal }}
  - [ ] Install Bitwarden & Login
  - Bitwarden Extension Settings
    - [ ] Copy TOTP automatically
    - [ ] Make Bitwarden your default password manager
    - [ ] Unlock with PIN
{{- end }}
  - [ ] Set up Sync
  - [ ] Set search engine
  - [ ] Remove VPN from toolbar and pin extensions
  - [ ] Dark Reader extension settings
  - [ ] Disable `Save and autofill payment info`
  - [ ] Disable `Save and autofill addresses`
  - [ ] Disable all under `Firefox data collection and use`
- [ ] Brave
  - [ ] Set up sync
  - [ ] Set search engine
  - Appearance
    - Customize your toolbar
      - [ ] Disable VPN
      - [ ] Disable Leo AI
      - [ ] Disable Wallet
      - [ ] Disable Rewards
- [ ] Thunderbird
  - [ ] Add the mailbox.org account
{{- if eq $os "darwin" }}
- [ ] Ghostty
  - [ ] Enable self update
{{- end }}
- [ ] Mullvad VPN
  - [ ] Set to run on startup
{{- if eq $os "windows" }}
- [ ] NVIDIA App
  - [ ] Install drivers
{{- end }}
- [ ] Obsidian
  - [ ] Sync Main vault to ~{{ $sep }}obsidian
{{- if eq $os "windows" }}
  - [ ] Set up backup in Proton Drive
- [ ] PrusaSlicer
  - [ ] Do initial run, then copy over old config
- [ ] WinRAR
  - [ ] Do file associations
{{- else if eq $os "darwin" }}
- [ ] Rectangle
  - [ ] Grant permissions
  - [ ] Set to open at login
{{- end }}

## Simple Logins
{{ if eq $os "windows" }}
- [ ] Apple Music
- [ ] Apple TV
{{- end }}
- [ ] Disney+
{{- if eq $os "windows" }}
- [ ] Dolby Access
{{- end }}
- [ ] Microsoft 365
- [ ] Mullvad VPN
- [ ] Netflix
{{- if ne $os "linux" }}
- [ ] Paprika
{{- end }}
- [ ] Paramount+
- [ ] Prime Video
- [ ] VSCode
{{- if eq $os "windows" }}

## Manual Config

- VLC
  - [ ] Interface > Use Dark Palette
{{- end }}
