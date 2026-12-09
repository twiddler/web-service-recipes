{ pkgs, ... }:
let
  domain = "foobarbaz.duckdns.org";
in
{
  services.nginx = {
    enable = true;
    virtualHosts.${domain} = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null; # "When using Nginx with the DNS challenge, you must set acmeRoot = null to force DNS validation instead of HTTP. This is an important detail in [the documentation](https://nixos.org/manual/nixos/stable/#module-security-acme-config-dns-with-vhosts). [Issue #210807](https://github.com/NixOS/nixpkgs/issues/210807) provides some detail on why this is needed." -- https://nixos.wiki/wiki/ACME

      locations."/" = {
        return = "200 'Hello world!'";
        extraConfig = ''
          default_type text/html;
        '';
      };
    };
  };

  networking.firewall.allowedTCPPorts = [
    80 # HTTP (for redirecting to HTTPS)
    443 # HTTPS
  ];

  security.acme = {
    acceptTerms = true;

    certs.${domain} = {
      email = "xci75863@zefvo.com";

      dnsProvider = "duckdns";
      environmentFile = "${pkgs.writeText "duckdns-credentials" ''
        DUCKDNS_TOKEN=xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
      ''}";
    };
  };
}
