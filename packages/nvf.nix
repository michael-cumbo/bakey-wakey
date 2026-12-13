{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; })
}:
let
  inherit (inputs) nvf rnvim;
in
(nvf.lib.neovimConfiguration {
  extraSpecialArgs = {
    inherit rnvim;
  };
  inherit pkgs;
  modules = [ ../modules/nvf.nix ];
}).neovim
