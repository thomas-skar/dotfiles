{
  perSystem = { pkgs, ... }: {
    devShells.default = pkgs.mkShell {
      name = "dotfiles";

      shellHook = ''
        echo "dev shell active!"
      '';

      packages = with pkgs; [
        nil
        nixd
        nixfmt
        alejandra
      ];
    };

  };
}
