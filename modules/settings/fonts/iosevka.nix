{
  flake.homeModules = {
    /**
      Custom Iosevka font build
    */
    fonts-iosevka =
      { pkgs, ... }:
      let
        iosevka = pkgs.iosevka.override {
          set = "Custom";
          privateBuildPlan = ''
            [buildPlans.IosevkaCustom]
            family = "Iosevka Custom"
            spacing = "term"
            serifs = "sans"
            noCvSs = false
            exportGlyphNames = true

              [buildPlans.IosevkaCustom.ligations]
              inherits = "dlig"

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

      in
      {
        home.packages = [
          iosevka
        ];
      };
  };
}
