{ config, pkgs, lib, ... }:
{
    programs.hyprland = {
        enable = true;
        xwayland.enable = true;
    };

     programs.niri = {
        enable = true;
        package = pkgs.niri;
    };
    services.xserver.enable = true;
    xdg.portal.enable = true;
    xdg.portal.extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        # hyprland portal comes from programs.hyprland (ryoku pins its own
        # build); listing it here too collides on the unit name
        pkgs.kdePackages.xdg-desktop-portal-kde
    ];
xdg.portal.config = {
  common.default = [ "gtk" ];
  hyprland.default = [ "hyprland" "gtk" ];
  # mkDefault so the ryoku module's niri portal config wins while enabled
  niri.default = lib.mkDefault [ "gtk" ];
};
    services.flatpak.enable = true;
    services.gvfs.enable = true;
    services.displayManager.ly.enable = true;
    
    
    # Desktop Manager
services.desktopManager.plasma6.enable = true;
}
