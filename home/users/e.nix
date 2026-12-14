# /etc/nixos/home/users/e.nix
# my daily drive just for gaming, spicetify, and some other stuff that i use daily
{ pkgs, inputs, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.system};
in
{
  imports = [ 
    ../default.nix 
     ../modules/noctalia.nix
     ../modules/niri.nix         
  ];

  home.username = "e";
  home.homeDirectory = "/home/e";
  home.stateVersion = "24.05";

  programs.spicetify = {
    enable = true;
    # No pinned theme: use the default theme and pick themes via the
    # marketplace custom app in Spotify instead of spicePkgs.themes.text.
    # (Marketplace installs are browse-only with spicetify-nix; pinning a
    # marketplace theme declaratively would need its name/src here.)
    enabledCustomApps = with spicePkgs.apps; [ marketplace ];
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      hidePodcasts
      shuffle
    ];
  };

  home.packages = with pkgs; [
    gcc
    nodejs
    mpv
    imv
    libreoffice-fresh
    inputs.claude-desktop.packages.${pkgs.system}.claude-desktop-with-fhs
  ];

  # LazyVim plugin dir3
  home.file.".config/nvim/lua/plugins/.keep".text = "";
}