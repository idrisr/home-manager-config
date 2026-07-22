rec {
  hm = builtins.getFlake "/home/hippoid/home-manager-config";
  nixpkgs = builtins.getFlake "nixpkgs";
  pkgs = nixpkgs.outputs.legacyPackages.x86_64-linux;
}
