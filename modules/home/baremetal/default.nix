{ config, pkgs, user, drawterm, floorp, ... }:

{
  imports = [
    ../../desktop/programs/web-browsers.nix
    ../../desktop/programs/virtualization.nix
    ../../desktop/programs/containers.nix
    ../../desktop/programs/productivity.nix
    ../../desktop/programs/development-tools.nix
    ../../desktop/programs/compression.nix
    ../../desktop/programs/multimedia.nix
    ../../desktop/programs/misc.nix
    ../../desktop/programs/console-games.nix
    ../../desktop/programs/compat-layer.nix
  ];

  home = {
    username = user;
    homeDirectory = "/home/${user}";
    stateVersion = "25.05";

    packages = [ pkgs.dosbox-x drawterm floorp ];
  };

  programs = {
    home-manager.enable = true;

    inherit (import ../configs.nix pkgs) git emacs;
  };
}
