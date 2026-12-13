{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix { inherit inputs; }),
  starship ? import ./starship.nix { inherit inputs pkgs; }
}:
let
  inherit (inputs) wrappers;
  inherit (inputs.nixpkgs) lib;
in
wrappers.lib.evalPackage (
  { wlib, ... }: {
    inherit pkgs;
    imports = [ wlib.wrapperModules.fish ];
    shellAliases = {
      nvf = "nix run github:oTheAnalyst/bakey-wakey#nvf_raf";
      tts = "echo hello";
      l = "lsd -l";
      la = "lsd -a";
      lla = "lsd -la";
      lt = "lsd --tree";

    };
    configFile.content = ''
      zoxide init fish | source
      set -e fish_private_mode
      set -g fish_history fish
      fish_config theme choose default
      eval (zellij setup --generate-auto-start fish | string collect) 
      ${lib.getExe starship} init fish | source
      if command -q nix-your-shell
        nix-your-shell fish | source
      end
    '';
    completionFiles = { };

  }
)
