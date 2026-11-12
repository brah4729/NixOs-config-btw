{ ... }:

{
  programs.ryoku = {
    enable = true;

    # sessions land in Ly; all three Ryoku providers are installed regardless
    defaultCompositor = "niri";
    browser = "firefox";
    shell = "fish";

    # appends ryotunes.cachix.org (public key) to nix substituters
    binaryCache.enable = true;

    optionalApps = [
      "prompt"
      "fastfetch"
      "yazi"
      "cli-tools"
      "pavucontrol"
      "songrec"
      "openrgb"
      "upscale"
      "gamescope"
      "gamemode"
      "mangohud"
      "vm"
      "docker"
      "mise"
    ];
  };

  # ryoku computes its sddm.enable default by probing every other display
  # manager option, which infinitely recurses against nixpkgs' own sddm
  # definitions. Ly owns this host anyway; the explicit false also stops the
  # recursive default from being evaluated.
  services.displayManager.sddm.enable = false;
}
