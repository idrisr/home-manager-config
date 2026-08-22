{ pkgs, ... }: {
  home.packages = [ pkgs.mp3gain ];
  programs.beets = {
    enable = true;

    settings = {
      directory = "~/music/navidrome/music";
      library = "~/.config/beets/library.db";

      plugins = [
        "embedart"
        "fetchart"
        "musicbrainz"
        "scrub"
        "discogs"
      ];

      paths = {
        default = "$albumartist/$album%aunique{}/$track $title";
        singleton = "Singles/$artist/$title";
        comp = "Compilations/$album%aunique{}/$track $title";
      };

      import = {
        move = true;
        write = true;
      };

      fetchart.auto = true;
    };
  };
}
