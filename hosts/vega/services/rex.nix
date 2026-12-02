{
  services.rex.loginServer = {
    enable = true;
    tailscaleServe.enable = true;
    accounts.anmol.principals = [ "tailscale:*" ];
  };
}
