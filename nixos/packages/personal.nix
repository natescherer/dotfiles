{
  lib,
  pkgs,
  specialArgs,
  ...
}: let
  available = lib.meta.availableOn pkgs.stdenv.hostPlatform;
in {
  imports = [../components/pwas.nix];

  # Packages for personal machines only. Those without a build for the host
  # platform are skipped.
  config = lib.mkIf specialArgs.isPersonal {
    environment.systemPackages = lib.filter available [
      pkgs.bitwarden-cli
      pkgs.bitwarden-desktop
      pkgs.discord
      pkgs.obsidian
      pkgs.slack
      pkgs.thunderbird
      pkgs.ticktick
      pkgs.yubioath-flutter
    ];

    programs.localsend = {
      enable = true;
      openFirewall = true;
    };

    # The default package is the CLI only; this one adds the GUI.
    services.mullvad-vpn = {
      enable = true;
      package = pkgs.mullvad-vpn;
    };

    # Yubico Authenticator reaches the key through this.
    services.pcscd.enable = true;

    users.users.${specialArgs.userName}.extraGroups = ["docker"];

    virtualisation.docker = {
      enable = true;
      autoPrune.enable = true;
    };

    xdg.mime.defaultApplications = {
      "message/rfc822" = "thunderbird.desktop";
      "text/calendar" = "thunderbird.desktop";
      "x-scheme-handler/mailto" = "thunderbird.desktop";
    };
  };
}
