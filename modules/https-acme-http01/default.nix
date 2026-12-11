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

      locations."/" = {
        return = "200 'Hello world!'";
        extraConfig = ''
          default_type text/html;
        '';
      };
    };
  };

  networking.firewall.allowedTCPPorts = [
    80 # HTTP (for the HTTP-01 ACME challenge)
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
    };
  };
}
