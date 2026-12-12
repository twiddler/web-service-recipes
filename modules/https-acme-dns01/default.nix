{ pkgs, ... }:
let
  domain = "foobarbaz.duckdns.org";
  group = "cert-example";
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

  # Use a dedicated group for this certificate so that:
  # - nginx can read this certificate, but not other certificates in the "acme" group,
  # - other users in the "nginx" group cannot read this certificate's private key, and
  # - the ACME renewal service does not run with the "nginx" group.
  users.groups.${group} = { };
  users.users.nginx.extraGroups = [ group ];

  security.acme = {
    acceptTerms = true;

    certs.${domain} = {
      inherit group;

      email = "xci75863@zefvo.com";

      dnsProvider = "duckdns";
      environmentFile = "${pkgs.writeText "duckdns-credentials" ''
        DUCKDNS_TOKEN=xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx
      ''}";
    };
  };
}
