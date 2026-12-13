{
  description = "a basic flake for data analysis";

  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs) nixpkgs;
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
        pkgs: system: import ./modules/devShell.nix { inherit inputs pkgs;}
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
