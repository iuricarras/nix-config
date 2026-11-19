{config, ...}: let
  hostname = config.hostSpec.server.hostname;
in {
  services.vaultwarden = {
    enable = true;
    domain = "mnemosyne.${hostname}";
    configureNginx = true;
    backupDir = "/var/backup/vaultwarden";
  };

 services.nginx.virtualHosts.${config.services.vaultwarden.domain} = {
    sslCertificate = "${config.sops.secrets."certs/pub".path}";
    sslCertificateKey = "${config.sops.secrets."certs/key".path}";
  };
}
