You can try this out on a virtual machine. You can run it with QEMU like so:

```console
$ ./build.sh && ./run.sh
```

# HTTP

QEMU maps port 8080 on the host to port 80 (HTTP) on the virtual machine (see `./configuration.nix`).

In another terminal on the host, send an HTTP request to the virtual machine:

```console
$ curl localhost:8080
```

# SSH

QEMU maps port 2222 on the host to port 22 (SSH) on the virtual machine (see `./configuration.nix`).

In another terminal on the host, connect via SSH:

```console
$ ./connect.sh
```

# Shutdown

You can shut down the machine via QEMU:

- <kbd>Ctrl</kbd>+<kbd>A</kbd> then <kbd>x</kbd> to quit immediately, or
- <kbd>Ctrl</kbd>+<kbd>A</kbd> then <kbd>c</kbd> by `system_powerdown` to shutdown gracefully.

# Credits

- https://nix.dev/tutorials/nixos/nixos-configuration-on-vm.html
- https://gist.github.com/FlakM/0535b8aa7efec56906c5ab5e32580adf
