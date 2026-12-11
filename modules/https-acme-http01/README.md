This is a minimal working example of an HTTPS service on a single machine using a certificate obtained via ACME HTTP-01.

# Scope

This includes

- obtaining and renewing a TLS certificate via ACME HTTP-01,
- answering HTTPS requests with `200` and "Hello world!",
- redirecting HTTP requests to HTTPS (`forceSSL`), and
- opening the ports for accepting HTTP (ACME challenge and redirect) and HTTPS requests.

# Manual setup

Unlike DNS-01, HTTP-01 requires Let's Encrypt's validation servers to reach your machine over the public internet on TCP port 80 (`http://<domain>/.well-known/acme-challenge/<token>`). Before deploying, you must manually:

## 1. Domain & DNS

1. Pick a domain you control (for example, create a subdomain at https://www.duckdns.org).
2. Determine your public IP address.

   ```console
   curl -4 https://ifconfig.me
   ```

3. Ensure your ISP provides a real public IP (not CGNAT).
4. Point its `A` record to your public IPv4 address (and optionally its `AAAA` record to your public IPv6 address).
5. Set `domain` and `email` in `./default.nix`.

## 2. Router & firewall (if behind NAT)

If your machine is behind a home router rather than directly exposed on a public IP:

1. Forward external TCP port 80 on your router to port 80 on your machine.
2. Optionally forward external TCP port 443 to port 443 on your machine so you can reach the HTTPS service from outside your LAN.
3. Ensure your ISP does not block inbound port 80.

## 3. Extra steps when testing with `targets/local-vm`

QEMU forwards host port `8080` → guest port `80` and host port `8443` → guest port `443` (listening on all host interfaces by default). To let Let's Encrypt reach the VM:

1. On your router, forward external **TCP port 80** → `<your host's LAN IP>:8080` (and optionally external **TCP port 443** → `<your host's LAN IP>:8443`).
2. Allow inbound TCP port 8080 (and **8443** if forwarding HTTPS) in your host machine's firewall.

   Imperatively:

   ```console
   sudo iptables -I nixos-fw -p tcp --dport 8080 -j ACCEPT
   ```

   Declaratively:

   ```nix
   {
     networking.firewall.allowedTCPPorts = [
       8080
     ];
   }
   ```

3. Only set an `A` (IPv4) record for your domain—do **not** set an `AAAA` record. QEMU user-mode port forwarding only supports IPv4, and Let's Encrypt prefers IPv6 when present.

Everything else—serving the challenge response, requesting the certificate, configuring nginx, and renewing the certificate—is automated by NixOS (`security.acme` and `services.nginx`).

# Credits

- https://nixos.org/manual/nixos/stable/#module-security-acme
- https://letsencrypt.org/docs/challenge-types/#http-01-challenge
