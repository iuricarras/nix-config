{
  pkgs,
  lib,
  config,
  ...
}: let
  hostname = config.hostSpec.server.hostname;
in {
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud35;
    hostName = "apollo.${hostname}";
    config.adminuser = null;
    https = true;
    database.createLocally = true;
    config.dbtype = "mysql";
    configureRedis = true;
    maxUploadSize = "25G";
    settings.enabledPreviewProviders = [
      "OC\\Preview\\BMP"
      "OC\\Preview\\GIF"
      "OC\\Preview\\JPEG"
      "OC\\Preview\\Krita"
      "OC\\Preview\\MarkDown"
      "OC\\Preview\\MP3"
      "OC\\Preview\\OpenDocument"
      "OC\\Preview\\PNG"
      "OC\\Preview\\TXT"
      "OC\\Preview\\XBitmap"
      "OC\\Preview\\HEIC"
    ];
  };
  services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
    forceSSL = true;
    sslCertificate = "${config.sops.secrets."certs/pub".path}";
    sslCertificateKey = "${config.sops.secrets."certs/key".path}";
  };
}
