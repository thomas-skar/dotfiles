{
  inputs,
  ...
}:
{
  flake.nixosModules.labwc = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.labwc ];

    environment.variables = {
      WLR_BACKEND = "wayland,libinput,drm";
      WLR_RENDERER = "vulkan";
      WLR_RENDERER_ALLOW_SOFTWARE = "1";
      WLR_RENDERER_FORCE_SOFTWARE = "0";
      WLR_NO_HARDWARE_CURSORS = "1";
      XKB_DEFAULT_LAYOUT = "no";
      QT_QPA_PLATFORM = "wayland";
      ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    };
  };

  flake.homeModules.labwc =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.custom = {
        labwc = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          cfg = config.custom;
        in
        lib.mkIf cfg.labwc {
          home.packages = [
            pkgs.wlrctl
            pkgs.lswt
            pkgs.coreutils
            pkgs.util-linux
            inputs.run-or-raise.packages."x86_64-linux".ror
            inputs.run-or-raise.packages."x86_64-linux".bm
            inputs.run-or-raise.packages."x86_64-linux".wtw # TODO: service
          ];

          wayland.windowManager.labwc = {
            enable = true;
            package = pkgs.labwc;
            autostart = [ "noctalia" ];
            environment = [
              "XKB_DEFAULT_LAYOUT=no"
              "XDG_CURRENT_DESKTOP=labwc:wlroots"
              "XDG_SESSION_TYPE=wayland"
              "XCURSOR_THEME=Adwaita"
              "QA_QPA_PLATFORM=wayland"
              "TMPDIR=$HOME/tmp"
              "WLR_BACKEND=wayland,libinput,drm"
              "WLR_RENDERER=vulkan"
              "WLR_RENDERER_ALLOW_SOFTWARE=1"
              "WLR_RENDERER_FORCE_SOFTWARE=0"
              "WLR_NO_HARDWARE_CURSORS=1"
              "ELECTRON_OZONE_PLATFORM_HINT=wayland"
              "GDK_DEBUG=no-portals"
            ];
            systemd.enable = true;
          };

          wayland.systemd.target = "labwc-session.target";

          xdg.configFile = lib.mkMerge [
            (lib.mkIf (cfg.repo == "") {
              "labwc/menu.xml" = {
                source = ./menu.xml;
                force = true;
              };
            })
            (lib.mkIf (cfg.repo == "") {
              "labwc/rc.xml" = {
                source = ./rc.xml;
                force = true;
              };
            })
          ];

          home.file = lib.mkMerge [
            (lib.mkIf (cfg.repo == "") {
              ".local/share/themes/nix/labwc/themerc" = {
                source = ./themerc;
                force = true;
              };
            })
          ];

          home.activation.labwc = lib.mkAfter ''
            if [[ -n "${cfg.repo}" ]]; then
              mkdir -p "$HOME/.config/labwc"
              ln -sf "${cfg.repo}/modules/desktop/labwc/rc.xml" "$HOME/.config/labwc/rc.xml"
              ln -sf "${cfg.repo}/modules/desktop/labwc/menu.xml" "$HOME/.config/labwc/menu.xml"
              mkdir -p "$HOME/.local/share/themes/nix/labwc"
              ln -sf "${cfg.repo}/modules/desktop/labwc/themerc" "$HOME/.local/share/themes/nix/labwc/themerc"
            fi
          '';
        };
    };
}
