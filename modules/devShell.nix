{
  pkgs ? import <nixpkgs> { }
}:
{

  default = pkgs.mkShell {

    packages =
      with pkgs;
      [
        direnv
        nix-your-shell
        nixpkgs-fmt
        lazygit
        ncurses
        ripgrep
        zoxide
        git
        gradle
        fzf
      ]
      # ++ (with self.packages.${system}; [
      #   starship
      #   fish
      # ]
      ;

    shellHook =
      #bash
      ''
        ip link set dev eth0 mtu 1400
        fish 
      '';
  };
  extra-utilz = pkgs.mkShell {
    packages = with pkgs; [
      (writeShellScriptBin "y" ''exec yazi "$@" '')
      yazi
      tree
      duckdb
      zellij
      bat
      lsd
    ];
  };
  # full-shell = pkgs.mkShell {
  #   # inputsFrom = with self.devShells.${system}; [
  #     default
  #     extra-utilz
  #   ];
  # };
}
