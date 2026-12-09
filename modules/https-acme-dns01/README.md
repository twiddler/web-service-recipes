This is a minimal working example of an HTTPS service on a single machine using a certificate obtained via ACME DNS-01 with DuckDNS.

# Scope

This includes

- obtaining and renewing a TLS certificate via ACME DNS-01 (using DuckDNS),
- answering HTTPS requests with `200` and "Hello world!",
- redirecting HTTP requests to HTTPS (`forceSSL`), and
- opening the ports for accepting HTTP (redirect) and HTTPS requests.

# DuckDNS setup

DuckDNS has no API for creating accounts or subdomains, so you must manually:

1. Sign in at https://www.duckdns.org.
2. Create a subdomain (e.g. `my-example` → `my-example.duckdns.org`).
3. Copy your account **token** from the DuckDNS dashboard.
4. Set `domain`, `email`, and `DUCKDNS_TOKEN` in `./default.nix`.

Everything else—creating and cleaning up the `_acme-challenge` TXT record, requesting the certificate, and renewing it—is automated by NixOS (`security.acme`). Because DNS-01 only makes outbound connections from your machine, you do **not** need to forward ports on your router to obtain a certificate.

# Credits

- https://nixos.org/manual/nixos/stable/#module-security-acme
