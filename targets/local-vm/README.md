You can try an example (see `../../examples`) out on a virtual machine. You can run it with QEMU like so:

```console
$ ./build.sh <example> && ./run.sh
```

For instance, `./build.sh http && ./run.sh` or `./build.sh https-self-signed && ./run.sh`.

# HTTP

QEMU maps port 8080 on the host to port 80 (HTTP) on the virtual machine (see `./configuration.nix`).

In another terminal on the host, send an HTTP request to the virtual machine:

```console
$ ./probe/get-via-http.sh
```

# HTTPS

QEMU maps port 8443 on the host to port 443 (HTTPS) on the virtual machine (see `./configuration.nix`).

In another terminal on the host, send an HTTPS request to the virtual machine:

```console
$ ./probe/get-via-https.sh                            # for localhost / self-signed
$ ./probe/get-via-https-domain.sh --staging <domain>  # for ACME examples (staging CA)
$ ./probe/get-via-https-domain.sh <domain>            # for ACME examples (production CA)
```

To inspect the TLS certificate served by the virtual machine:

```console
$ ./probe/inspect-certificate.sh <domain>
```

# SSH

QEMU maps port 2222 on the host to port 22 (SSH) on the virtual machine (see `./configuration.nix`).

In another terminal on the host, connect via SSH:

```console
$ ./probe/connect-via-ssh.sh
```

# Shutdown

You can shut down the machine via QEMU:

- <kbd>Ctrl</kbd>+<kbd>A</kbd> then <kbd>x</kbd> to quit immediately, or
- <kbd>Ctrl</kbd>+<kbd>A</kbd> then <kbd>c</kbd> followed by `system_powerdown` to shutdown gracefully.

# Credits

- https://nix.dev/tutorials/nixos/nixos-configuration-on-vm.html
- https://gist.github.com/FlakM/0535b8aa7efec56906c5ab5e32580adf
