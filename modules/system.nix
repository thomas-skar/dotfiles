{
  self,
  inputs,
  lib,
  ...
}:
let
  nixosModules = with self.nixosModules; [
    # dependencies
    home-manager
    system-graphics

    # desktop environment
    labwc
    noctalia

    # settings
    sql
    xdg
    apparmor
    etc-shells

    # services
    gdm
    keyd
    aide
    podman
    systemd
    thinkfan
    jottacloud

    # programs
    slack
    signal
    obsidian
    chromium
    protonmail
    onepassword
    microsoft-teams
  ];

  homeModules = with self.homeModules; [
    # desktop
    noctalia

    # settings
    git
    ssh
    gtk
    displays

    # font (settings)
    fonts
    fonts-apple
    fonts-iosevka

    # programs
    foot
    gram
    gimp
    yaak
    kitty
    ghidra
    spotify
    ghostty
    epiphany
    qalculate
    librewolf
    libreoffice
    door-knocker
    microsoft-edge
    system-config-printer

    # shell tools, etc
    gh
    uv
    fd
    sd
    jq
    bat
    eza
    vim
    k8s
    fzf
    argo
    witr
    fish
    bash
    just
    mise
    btop
    doxx
    dust
    tldr
    ilspy
    atuin
    sqlit
    xleak
    zoxide
    zellij
    direnv
    devenv
    lazygit
    ripgrep
    gh-dash
    vi-mongo
    argonaut
    starship
    fastfetch
    television
    lazyjournal
    systemctl-tui
  ];
in
{
  # nixos (system-manager) configuration
  flake.nixosModules.system-configuration = { pkgs, ... }: {
    imports = nixosModules;

    environment.systemPackages = [
      pkgs.coreutils
      pkgs.libinput
    ];

    nixpkgs.hostPlatform = "x86_64-linux";
    nixpkgs.config.allowUnfree = true;

    nix.enable = true;
    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [ "thomas" ];
      auto-optimise-store = true;
      trusted-substituters = [
        "https://cache.nixos.org/"
        "https://cache.numtide.com"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      ];
      sync-before-registering = true;
    };

    system.autoUpgrade = {
      enable = false;
    };

    system-manager = {
      linkCurrentSystem = true;
    };

    services.userborn = {
      enable = lib.mkForce true;
      importLegacyState = true;
      static = false;
    };

    users.users."thomas" = {
      enable = true;
      isNormalUser = true;
      createHome = false;
      uid = 1000;
      group = "thomas";
      extraGroups = [ ];
      home = "/home/thomas";
      homeMode = "700";
      shell = "/etc/profiles/per-user/thomas/bin/fish";
      useDefaultShell = true;
    };
    users.groups."thomas".gid = 1000;

    home-manager.users."thomas" = self.homeModules.home-configuration;
  };

  # home(-manager) configuration
  flake.homeModules.home-configuration = {
    imports = homeModules ++ [ inputs.neovim.homeModules.default ]; # TODO: move

    # TODO: neovim module
    neovim = {
      enable = true;
      defaultEditor = true;
      copilot = true;
      symlinkPath = "/home/thomas/code/nvim";
    };
    # TODO: neovim module
    neovide = {
      enable = true;
      font = "IosevkaCustom Nerd Font";
      guiFont = "IosevkaCustom Nerd Font:h12";
    };
    # TODO: separate module
    custom = {
      repo = "/home/thomas/code/dotfiles";
      gram = true;
      kitty = true;
      noctalia = true;
      zellij = true;
      labwc = true;
    };

    home = {
      username = "thomas";
      homeDirectory = "/home/thomas";
      stateVersion = "26.11";
      sessionPath = [ "$HOME/.local/bin" ];
      sessionVariables = { };
    };

    programs.man.generateCaches = false;
  };

  # system manager config(s)
  flake.systemConfigs.default = inputs.system-manager.lib.makeSystemConfig {
    modules = [ self.nixosModules.system-configuration ];
  };

  flake.systemConfigs.x86_64-linux.systemConfigs.default = self.systemConfigs.default;
}
