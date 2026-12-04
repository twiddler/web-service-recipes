This is a collection of examples of how to deploy web services and managing the machines they run on.

# Modules

There are features I need my machines to have. I separated them into `./modules`:

- `http`: Configures an HTTP service. (Note that HTTP is not encrypted. Use HTTPS instead for anything that requires encryption.)
- `ssh`: Allows you to check on a running machine. Useful for investigating issues with services or looking at logs.

Coming soon:

- `https`: Configures an HTTPS service, including renewing certificates with [Let's Encrypt](https://letsencrypt.org/).
- `vpn`: Sets up a virtual private network. Useful for private things you want to access from anywhere.

# Targets

There are several ways of deploying the examples on machines:

- `local-vm`: Runs a configuration in a virtual machine on this host. Good for experimenting; saves you from buying or renting a machine.
- `bare-metal`: Installs NixOS and the custom configuration on a physical machine via an ISO installation medium. Saves you from having to install some default configuration first.
- `hosted`: Notes on NixOS-friendly hosting providers.

Coming soon:

- `tf`: For managing rented machines declaratively.

See `./targets` and the respective `./targets/*/README.md` for details.
