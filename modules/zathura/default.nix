{ config, pkgs, lib, ... }:
let
  extraConfig = ''
    set synctex true
    set synctex-editor-command "nvim --remote-silent +%{line} %{input}"
    set selection-clipboard clipboard
    set sandbox none
    set guioptions none
    map D set first-page-column 1:1
    map E set first-page-column 1:2
  '';
in
{
  config = {
    home.file."Applications/Zathura.app" = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      source = "${import ./app.nix {
        inherit pkgs;
        package = config.programs.zathura.package;
      }}/Applications/Zathura.app";
    };

    programs.zathura = {
      enable = true;
      package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
        (pkgs.zathuraPkgs.overrideScope (final: prev: {
          zathura_core = prev.zathura_core.overrideAttrs (old: {
            mesonFlags = (old.mesonFlags or [ ]) ++ [
              "-Dtests-x11=disabled"
              "-Dtests-wayland=disabled"
            ];
          });
        })).zathuraWrapper
      );
      extraConfig = extraConfig;
    };
  };
}
