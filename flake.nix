{
  description = "a basic flake for data analysis";

  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs)
        wrappers
        nvf
        rnvim
        nixpkgs
        ;
      forEachPkgs =
        f:
        lib.mapAttrs (
          system: pkgs:
          f (import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          }) system
        ) nixpkgs.legacyPackages;
      inherit (nixpkgs) lib;
    in
    {
      devShells = forEachPkgs (
        pkgs: system: {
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
              ++ (with self.packages.${system}; [
                starship
                fish
              ]);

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
          full-shell = pkgs.mkShell {
            inputsFrom = with self.devShells.${system}; [
              default
              extra-utilz
            ];
          };
        }
      );
      packages = forEachPkgs (
        pkgs: system: {
          fish = import ./packages/fish.nix {
            inherit inputs pkgs;
            inherit (self.packages.${system}) starship;
          };
          starship = import ./packages/starship.nix { inherit inputs pkgs; };
          nvf_raf = import ./packages/nvf.nix { 
            inherit inputs pkgs; 
          };
        }
      );
    };
}
