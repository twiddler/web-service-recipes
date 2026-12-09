This is a minimal working example of an HTTPS service on a single machine using a self-signed certificate.

# Scope

This includes

- generating a self-signed TLS certificate for `localhost`,
- answering HTTPS requests with `200` and "Hello world!",
- redirecting HTTP requests to HTTPS (`forceSSL`), and
- opening the ports for accepting HTTP (redirect) and HTTPS requests.

We deliberately do not

- obtain a CA-signed certificate (e.g. via Let's Encrypt), or
- keep the private key out of `/nix/store`.
