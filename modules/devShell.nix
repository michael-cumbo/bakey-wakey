{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; }),
  starship ? import ../packages/starship.nix { inherit inputs pkgs; },
  fish ? import ../packages/fish.nix { inherit inputs pkgs starship; },
}:
rec {
  default = pkgs.mkShell {

    packages =
      with pkgs;
      [
        tack
        nixpkgs-fmt
        lazygit
        ncurses
        ripgrep
        zoxide
        git
        gradle
        fzf
      ]
      ++ [
        starship
        fish
      ];

    shellHook =
      #bash
      ''
        echo "welcome to the analytics-development-toolkit"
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
  full-shell = pkgs.mkShell {
    inputsFrom =  [
      default
      extra-utilz
    ];
  };
}
