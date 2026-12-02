{
  imports = [
    ./caddy.nix
    ./forgejo.nix
    ./minecraft.nix
    ./miniflux.nix
    ./rex.nix
    ./ssh.nix
    ./syncthing.nix
    ./tailscale.nix
  ];

  virtualisation.podman.enable = true;
}
