{config, pkgs, inputs, ...}:
{
  programs.steam.enable = true;

    # System packages
  environment.systemPackages = with pkgs; [
    # Essential
    vim
    wget
    git
    curl
    htop
    xwayland-satellite
    mpvpaper

    #personal 
    ollama 
    llama-cpp
    claude-code
    opencode
    proton-vpn
    # Terminals
    kitty
    foot

    # Hyprland essentials
    waybar
    dunst
    rofi
    swww

    # File management
    thunar
    xfce.thunar-archive-plugin
    xfce.thunar-volman

    # Screenshots
    grim
    slurp
    wl-clipboard

    # Network
    networkmanagerapplet
    openssh
    lynx # for terminal browsing and testing network connectivity
    # Utilities
    unzip
    zip
    tree
    wineWowPackages.waylandFull
    protonplus
    alsa-utils
    chafa
    supertux #this is important for uhhh idk its just fun game to play and it works well on linux so yeah btw if you remove this the system fails to boot and you have to reinstall nixos so yeah dont remove this one its really important
    #pkgs.winboat
    # Development
    openjdk
    bun
    maven
    gradle

    # GUI Text Editors
     vscode     #absolute classic choice 
     zed-editor #faster but have a bit issues
     jetbrains.idea
     #nvim      #for maniac users who want to use their terminal for everything #forgot its already in home-manager config my bad
    
    # sublime4   # Temporarily disabled - may have insecure deps
    # Terminal utilities
    ripgrep
    fd
    eza
#decorations
    cmatrix
    cava
    #etc
    discord 
    fetch
    #lockscreen
    hyprlock
    hypridle
  ]++ [
    (inputs.nix-hermes.packages.${pkgs.system}.hermes-agent.override {
      extraDependencyGroups = [ "ddgs" ];
    })
  ];

  environment.sessionVariables.JAVA_HOME = "${pkgs.openjdk}/lib/openjdk";

}
