{
  config,
  lib,
  pkgs,
  ...
}: {
  services.prowlarr = {
    enable = true;
    openFirewall = true;
  };
  services.flaresolverr.enable = true;

}
