{
  flake.homeModules = {
    /**
      Custom Iosevka font build
    */
    fonts-iosevka =
      { pkgs, ... }:
      let
        # TODO: remove extra weights/ widths ?
        iosevka = pkgs.iosevka.override {
          set = "Custom";
          privateBuildPlan = ''
            [buildPlans.IosevkaCustom]
            family = "Iosevka Custom"
            spacing = "normal"
            serifs = "sans"
            noCvSs = true
            exportGlyphNames = false

              [buildPlans.IosevkaCustom.variants]
              inherits = "ss14"

            [buildPlans.IosevkaCustom.weights.Light]
            shape = 300
            menu = 300
            css = 300

            [buildPlans.IosevkaCustom.weights.Regular]
            shape = 400
            menu = 400
            css = 400

            [buildPlans.IosevkaCustom.weights.Medium]
            shape = 500
            menu = 500
            css = 500

            [buildPlans.IosevkaCustom.weights.Bold]
            shape = 700
            menu = 700
            css = 700

            [buildPlans.IosevkaCustom.widths.Normal]
            shape = 600
            menu = 5
            css = "normal"

            [buildPlans.IosevkaCustom.widths.SemiExtended]
            shape = 658
            menu = 6
            css = "semi-expanded"

            [buildPlans.IosevkaCustom.widths.Extended]
            shape = 720
            menu = 7
            css = "expanded"

            [buildPlans.IosevkaCustom.slopes.Upright]
            angle = 0
            shape = "upright"
            menu = "upright"
            css = "normal"

            [buildPlans.IosevkaCustom.slopes.Italic]
            angle = 9.4
            shape = "italic"
            menu = "italic"
            css = "italic"
          '';
        };

        iosevka-nerd = iosevka.overrideAttrs (oldAttrs: {
          nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ pkgs.nerd-font-patcher ];
          postInstall = (oldAttrs.postInstall or "") + ''
            mkdir -p $out/share/fonts/truetype/nerd
            for f in $out/share/fonts/truetype/*.ttf; do
              nerd-font-patcher --complete --outputdir $out/share/fonts/truetype/nerd "$f"
              rm "$f"
            done
          '';
        });
      in
      {
        home.packages = [
          iosevka-nerd
        ];
      };
  };
}
