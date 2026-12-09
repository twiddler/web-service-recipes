{ pkgs, ... }:
let
  # Note: Generating the private key here puts it in the world-readable Nix store. This is fine for a minimal self-signed example, but never do this for real keys.
  cert =
    pkgs.runCommand "self-signed-cert"
      {
        nativeBuildInputs = [ pkgs.openssl ];
      }
      ''
        mkdir -p $out
        openssl req -x509 -newkey rsa:3072 -noenc \
          -keyout $out/key.pem \
          -out $out/cert.pem \
          -days 365 \
          -subj "/CN=localhost" \
          -addext "subjectAltName=DNS:localhost,IP:127.0.0.1,IP:::1"
      '';
in
{
  services.nginx = {
    enable = true;
    virtualHosts.localhost = {
      forceSSL = true;
      sslCertificate = "${cert}/cert.pem";
      sslCertificateKey = "${cert}/key.pem";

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
}
