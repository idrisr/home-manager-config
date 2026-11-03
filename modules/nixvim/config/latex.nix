{ lib, pkgs, ... }:
{
  plugins.vimtex = {
    enable = true;
    texlivePackage = null;
    settings = {
      quickfix_autoclose_after_keystrokes = 3;
      quickfix_open_on_warning = 0;
      view_method = "zathura";
      # Avoid the D-Bus forward-search request when opening Zathura on macOS.
      view_forward_search_on_start = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin false;
      compiler_latexmk = {
        executable = "latexmk";
        continuous = 1;
        callback = 1;
        viewer = "General";
        options = [
          "-synctex=1"
          "-interaction=nonstopmode"
          "-file-line-error"
          "-verbose"
          "-shell-escape"
        ];
      };
    };
  };
}
