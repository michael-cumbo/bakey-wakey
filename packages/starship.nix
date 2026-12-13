{
  inputs ? (import ../.tack),
  pkgs ? (import ../modules/pkgs.nix {inherit inputs;}) 
}:
let
  inherit (inputs) wrappers;
in
wrappers.lib.evalPackage (
  {
    wlib,
    ...
  }:
  {
    inherit pkgs;
    imports = [ wlib.wrapperModules.starship ];
    settings = {

      "$schema" = "https://starship.rs/config-schema.json";

      format = "$username$hostname$directory$gcloud$aws$git_branch$git_state$git_status$cmd_duration\n$python$character";
      right_format = "$nix_shell";

      directory = {
        style = "blue";
      };

      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
        vimcmd_symbol = "[❮](green)";
      };

      git_branch = {
        format = "[$branch]($style)";
      };

      git_status = {
        format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218) ($ahead_behind$stashed)]($style)";
        style = "cyan";
        conflicted = "​";
        untracked = "​";
        modified = "​";
        staged = "​";
        renamed = "​";
        deleted = "​";
        stashed = "≡";
      };

      git_state = {
        format = "\([$state( $progress_current/$progress_total)]($style)\) ";
        style = "bright-black";
      };

      cmd_duration = {
        format = "[$duration]($style) ";
        style = "yellow";
      };

      python = {
        format = "[$virtualenv]($style) ";
        style = "bright-black";
        detect_extensions = [ ];
        detect_files = [ ];
      };

      gcloud = {
        format = "on [$symbol$project]($style) ";
        symbol = " ";
      };

      aws = {

        symbol = "  ";
      };

      nix_shell = {
        format = "[$symbol]($style) ";
        symbol = " ";
      };
    };
  }
)
