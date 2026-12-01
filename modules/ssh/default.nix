let
  user = "alice";
  allowLoginWithPassword = false;
in
{
  services.openssh = {
    enable = true;
    openFirewall = true;
    # ports = [ 2222 ]; # Defaults to 22. You might want to set a non-standard port to hinder automated attacks that only try the default port.
    settings = {
      PasswordAuthentication = allowLoginWithPassword;
      KbdInteractiveAuthentication = allowLoginWithPassword;
      PermitRootLogin = "no";
      AllowUsers = [ user ];
    };
  };

  users.mutableUsers = false;

  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    password = "password";
    openssh.authorizedKeys.keyFiles = [ ./authorized_keys ];
  };
}
