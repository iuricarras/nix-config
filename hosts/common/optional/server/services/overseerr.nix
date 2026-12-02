{ config, lib, pkgs, ... }:
{
  virtualisation.oci-containers = {
  backend = "docker";
  containers = {
    seerr = {
      image = "ghcr.io/seerr-team/seerr:latest";
      ports = ["5055:5055"];
      volumes = ["/var/docker/overseerr/config:/app/config"];
      environment = {
        LOG_LEVEL="debug";
        TZ="Europe/Lisbon";
      };
    };
  };
};

}