{
  virtualisation.vmVariant = {
    virtualisation = {
      graphics = false;
      forwardPorts = [
        {
          from = "host";
          host.port = 2222;
          guest.port = 22;
        }
        {
          from = "host";
          host.port = 8080;
          guest.port = 80;
        }
        {
          from = "host";
          host.port = 8443;
          guest.port = 443;
        }
      ];
    };
  };

  security.acme.defaults = {
    # "We highly recommend testing against our staging environment before using our production environment. This will allow you to get things right before issuing trusted certificates and reduce the chance of your running up against rate limits." -- https://letsencrypt.org/docs/staging-environment/
    server = "https://acme-staging-v02.api.letsencrypt.org/directory";

    # Bypass QEMU's / host's / router's DNS resolver during DNS-01 propagation checks to avoid stale caches.
    dnsResolver = "1.1.1.1:53";
  };
}
