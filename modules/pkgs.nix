{ inputs }:
import inputs.nixpkgs {
  system = builtins.currentSystem;
  config.allowUnfree = true;
}
