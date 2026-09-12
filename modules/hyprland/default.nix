{ pkgs, lib, ... }:
{
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk # screenshot, file chooser, etc.
      pkgs.xdg-desktop-portal-wlr
    ];
    config.common.default = [ "wlr" ];
  };


  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    systemd.enable = true;
    systemd.enableXdgAutostart = true;

    extraConfig = builtins.replaceStrings
      [ "@firefox@" "@ghostty@" "@gradia@" ]
      [ (lib.getExe pkgs.firefox) (lib.getExe pkgs.ghostty) (lib.getExe pkgs.gradia) ]
      (builtins.readFile ../../hyprland.lua);

    plugins = [
    ];

  };

  services.hyprshell = {
    enable = false;
    settings = {
      windows = {
        overview = { };
        switch = { };
      };
    };
  };

  home.packages = with pkgs; [
    grim
    hyprpaper
    pamixer
    slurp
    libinput
    sway
    wofi
    evtest
  ];
}
