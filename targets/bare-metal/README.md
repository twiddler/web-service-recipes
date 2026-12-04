I want to have a NixOS installation medium that

1. installs NixOS and
2. installs my custom configuration at the same time.

The default GUI installer (Calamares) does not support installing a custom NixOS configuration, so I have to use other tools.

This target defines the NixOS configuration for a bare-metal machine and uses [flake2installer](https://github.com/twiddler/flake2installer), which is configured in `../../flake.nix` (providing the `iso` package as well as `burn` and `try-in-vm` in the default dev shell). Follow the instructions in [flake2installer](https://github.com/twiddler/flake2installer) to build, test, flash, and run the installer.
