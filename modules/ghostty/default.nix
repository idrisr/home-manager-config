{ ... }: {
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      scrollback-limit = 10000;
      confirm-close-surface = false;
      window-decoration = true;
      window-padding-x = 5;
      window-padding-y = 5;
      font-family = "JetBrainsMono Nerd Font";
      font-size = 10;
    };
  };
}
