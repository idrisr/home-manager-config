pkgs:
let
  lib = pkgs.lib;
  commonNames = [
    "age"
    "mdformat"
    "amp-cli"
    "codex"
    "claude-code"
    "code2prompt"
    "mermaid-cli"
    "nixpkgs-fmt"
    "ocrmypdf"
    "pdftc"
    "pipe-rename"
    "pvm"
    "sorta"
    "sqls"
    "videoChapter"
    "mksession"
    "topdf"
  ];
  pick = name: if builtins.hasAttr name pkgs then pkgs.${name} else null;
  common = lib.filter (pkg: pkg != null) (map pick commonNames);
  linuxOnly = with pkgs; [
    blender
    ffmpeg_8-full
    signal-desktop
    kicad
    books
    booksDesktopItem
    brave
    droidcam
    cryptsetup
    obsidian
    gimp
    gradia
    obs-studio
    inotify-tools
    immich-cli
    # kdePackages.krohnkite
    kdePackages.kdenlive
    keepassxc
    libreoffice
    minicom
    nerd-fonts.jetbrains-mono
    newcover
    papers
    papersDesktopItem
    rofi
    # srtcpy
    techtalk
    techtalkDesktopItem
    # transcribe
    # topdf
    # vttclean
    wl-clipboard-rs
    # zotero
    # rnote
    # zulip
    # latexindent
  ];
in
common ++ lib.optionals pkgs.stdenv.isLinux linuxOnly
