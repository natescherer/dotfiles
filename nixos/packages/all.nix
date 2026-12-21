{
  lib,
  pkgs,
  ...
}: {
  # Packages for every machine. Those without a build for the host platform are
  # skipped.
  environment.systemPackages = lib.filter (lib.meta.availableOn pkgs.stdenv.hostPlatform) [
    pkgs.awscli2
    # The Python in azure-cli has no pip, so `az extension add` fails. Declare
    # extensions here instead.
    (pkgs.azure-cli.withExtensions [pkgs.azure-cli.extensions.azure-devops])
    pkgs.brave
    pkgs.browsers
    pkgs.curl
    pkgs.delta
    pkgs.fzf
    pkgs.gdu
    pkgs.gh
    pkgs.ghostty
    pkgs.git
    pkgs.git-credential-manager
    pkgs.google-cloud-sdk
    pkgs.jq
    pkgs.libnotify
    pkgs.micro
    pkgs.mise
    pkgs.sheldon
    pkgs.starship
    pkgs.vlc
    pkgs.vscode
    pkgs.vscodium
    pkgs.xdg-utils
    pkgs.yq-go
  ];

  xdg.mime.defaultApplications = {
    "text/html" = "software.Browsers.desktop";
    "x-scheme-handler/http" = "software.Browsers.desktop";
    "x-scheme-handler/https" = "software.Browsers.desktop";
  };
}
