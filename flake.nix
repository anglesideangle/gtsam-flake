{
  description = "Model-Based Design and Verification for Robotics";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable?tag=4.2";

    gtsam-src = {
      url = "github:borglab/gtsam";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, gtsam-src }:
    let
      forAllSystems =
        function:
        nixpkgs.lib.genAttrs [
          "x86_64-linux"
          "aarch64-linux"
          "risc64-linux"
          "aarch64-darwin"
        ] (system: function nixpkgs.legacyPackages.${system});
    in {
      packages = forAllSystems (pkgs: {
        default = pkgs.callPackage ./. { inherit gtsam-src; };
      });
    };
}
