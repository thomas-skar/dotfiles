{
  self,
  inputs,
  lib,
  ...
}:
let
  custom = {
    repo = "/home/thomas/code/dotfiles";
    gh = true;
    fish = true;
    yazi = false;
    gram = true;
    kitty = true;
    labwc = true;
    broot = false;
    zellij = true;
    noctalia = true;
    rustscan = true;

    enable = {
      neovim = true;
      neovide = true;
      opencode = true;
      starship = true;
      fzf = true;
      just = true;
      bat = true;
      ripgrep = true;
      dix = true;
      rom = true;
      ghostty = true;
      mise = true;
    };

    settings = {
      symlinkDirectory = "/home/thomas/code/dotfiles";

      ghostty.nightly = false;

      neovim = {
        nightly = false;
        defaultEditor = true;
        copilot = true;
        symlinkDirectory = "/home/thomas/code/nvim";
      };
      neovide = {
        font = "Iosevka Custom";
        fontSize = "12";
      };
    };
  };

  nixosOptions = {
    enable = {
      opencode = true;
    };
  };

  nixosModules =
    with self.nixosModules;
    [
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
    ]
    ++ [
      self.modules.nixos.default
    ];

  customHomeModules =
    with self.homeModules;
    [
      gh
      fish
      yazi
      gram
      kitty
      labwc
      broot
      zellij
      noctalia
      rustscan
    ]
    ++ [
      inputs.neovim.homeModules.default
      self.modules.homeManager.default
    ];

  homeModules = with self.homeModules; [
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
    gimp
    yaak
    ghidra
    spotify
    epiphany
    qalculate
    librewolf
    libreoffice
    door-knocker
    microsoft-edge
    system-config-printer

    # shell tools, etc
    uv
    fd
    sd
    jq
    eza
    vim
    k8s
    argo
    witr
    bash
    btop
    doxx
    dust
    tldr
    ilspy
    atuin
    sqlit
    xleak
    zoxide
    direnv
    # devenv
    lazygit
    gh-dash
    vi-mongo
    argonaut
    fastfetch
    television
    lazyjournal
    systemctl-tui
  ];
in
{

  # NOTE: nixos
  flake.nixosModules.system-configuration = { pkgs, ... }: {
    imports = nixosModules;

    custom = nixosOptions;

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

  # NOTE: home-manager
  flake.homeModules.home-configuration = {
    imports = customHomeModules ++ homeModules;

    custom = custom;

    home = {
      username = "thomas";
      homeDirectory = "/home/thomas";
      stateVersion = "26.11";
      sessionPath = [ "$HOME/.local/bin" ];
      sessionVariables = { };
    };

    programs.man.generateCaches = false;
  };

  # NOTE: system-manager
  flake.systemConfigs.default = inputs.system-manager.lib.makeSystemConfig {
    modules = [ self.nixosModules.system-configuration ];

    allowUnsupportedNixpkgs = true;
  };

  flake.systemConfigs.x86_64-linux.systemConfigs.default = self.systemConfigs.default;
}
