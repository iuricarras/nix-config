{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./nextcloud.nix
    ./plex.nix
    ./radarr.nix
    ./prowlarr.nix
    ./sonarr.nix
    ./discord.nix
    ./overseerr.nix
    ./homarr.nix
    # ./sops.nix
    ./ddclient.nix
    ./jellyfin.nix
    ./mongodb.nix
    ./syncthing.nix
    ./maintainer.nix
    ./authelia.nix
    ./pyload-ng.nix
    ./containers-update.nix
    ./vaultwarden.nix
  ];

  services = {
    logind.settings.Login.HandleLidSwitch = "ignore";
    mysql = {
      enable = true;
      package = pkgs.mariadb;
    };
  };
}
