{
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    ./disko-configuration.nix
    ./hardware-configuration.nix
    ./networking.nix
    ../../modules/nixos/common.nix
    ../../modules/nixos/nixsettings.nix
    ./services
  ];

  nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages;

  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  sops = {
    defaultSopsFile = ../../secrets/vega.yaml;
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
  };

  users = {
    users.anmol = {
      isNormalUser = true;
      uid = 1000;
      shell = config.programs.fish.package;
      extraGroups = [
        "wheel"
        "web"
      ];
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHEFb4CAY8laV5JmSD/AMgIZWBvF1uM8nLVFgzUu+JdP anmol@desktop"
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAR7+Yob0rPgb9cU9lov/rlraANaeRNNhAfth8eItn5PQr7lVUl7KHkBpva6diLpfNqbMJX6fvqP2nM3CRxcvA8DSGpaR3IOO/Dy0XGY2adzPW0NRvH78HOi8+v+0XVxs07JAXZVmnpxSf/z/NV0sAxGvxUgwdaVy0066zV913jrmhMy+8KzlVKDjIhPx6gYAyhk+GNo2qxREtA5Qg0GuHGaaONCWKm50ga/z1U5eimFkioadhB8MWG6LWh7twBYQ9o1YJeHqOKk1P3RKp/dSzSpHgm2e/0IqE2slOsh5DHf9PpN+qeXwVU2TXyzPuDKj3LET/LF1Xx6g+3k2l2Rj/+vFWy2FGpFGt0wayOgD2G5B+uimFflEq219TRqHC3i5EzlfcqHoC708eybdTDa17Frk3CkIoYs9qQhsbrHGOQXXUFAYQfE6VbkqdwE3p54ekHQk1KoWuchiVKe1eaTmcaUCgbwtf1SBh9UgPkl2A2DecT0BtKPHU6H3vj7sI2Q/Nc1++SzXAJQv/JdOWfEvz71qb4hzNnYBm/dTBXApSslkZblL74ndCk0tQpzi9+HcMRSyLpcG9YH4ufe4IdjywsxtCE+qaZEvw3uFNkFDA7VXNk5R1QcfQR+s/ZNFx/GtY5M9vhAJivYFrt5Fa2zVxoaEY47bskoMtYTfFWiHv7uJqcRbSActSL5wHfm3pqYLtlZNeAC+jgklVYIM4+Dgzvtnct9b+2FDPOxmkYtbhohYgWgCTnjLOOI3DRu0kkhoOBLGKrNZ5xT45waqpluUC70btGHweKWuS6N9+ydHqNEbh5OMg1/VLPtlnPmz0Ie72MJhrQhYDdYKZWX2F3duMVehkUNXQK5wu+S899aOWMQn9D9i1ZBsI9S1bCZ7QOHSwvXZMOBHLebgAlG5XEvSJV182zd6CjqA8viO8HbrBmYJWJZhlgXnWQjq6hPrpXDA0BknoGqgh/GXb3jywScCBM5xLEt02rrZYdRkzw2T7quUjoyqDYg4yy6Jed4+WAojGfMw4/V90CYsuy2h1GOApOgRQE9JmYfHAF/ncg8GSI7hKcAVO3g0Ivb6n1NOnw8ITTqGgcBzEKeu/PHQzAzEcXKmbuk3ZBsvjgCrxd4O5R0m+4hp0Ai6Eb1BGs0XRnkNbChROE+5o0fedd6XPgHEZZsU/PSNSieL4niKREBLVRlbCVP/glL7hL8BfqGajSUzi1cjwayf6tYIgnhKWTbiHjI3dVyD+LxhM9LRXAcgKH7U9Oyry5uaqE3EwvXTcoPiDGZMb/Yr+gW0xczLqvbW308LXJ2u/2FXgU+81HnXlk0eJzuZC6giiyVhhhCR0ih742hyiYMubC6c4F+WgvqoLt5trCeX5Seinga3BD0Xf/0E4YCFriOM8eyI3O4IPv5XHJ1NwvQoR7NevxQk+M/7KNp1kWiEth9WTAQrUBvakCokbvRpYf84tMFrNgx7GxMpzn7W4EOsFKcV+scB6BnZNZCd9y2+xbmNphsJGtq5Q/hS3+hTXDRenCkiRz8+baa0Mamp/f1vcTB0Y+SKYj/zMSGqWDOsAeA2snHCqDU6uz0WGistlK5qG47mJ3bBHFu0q/2LdhsVX8ijrBdGLULXNtupn07L8HD9+qRV+cJXzPUE+wEPZzmMjUWcltjJjIwNdwaHDd5D2MyqMN4Z0MxT5lwjcU+9mjFb+lhq6qr3O1qqVwp92xLeM6Dd+UpwhEjlCWRdMegCOa5y2x0QwrIOyc7FHQcG/BGkaVZi5qQerUMY0Lf2pFzXeF3EfdibdgLO9 pq"
      ];
    };
    groups = {
      "web" = { };
    };
  };

  programs.fish.enable = true;
  programs.zsh.enable = true;

  programs.git.enable = true;

  environment.systemPackages = with pkgs; [
    bat
    btop
    dix
    dua
    eza
    fd
    nix-search-cli
    ripgrep
    tmux
    vim
  ];

  time.timeZone = "Asia/Kolkata";
  time.hardwareClockInLocalTime = false;

  i18n.defaultLocale = "en_US.UTF-8";
  system.stateVersion = "25.05";
}
