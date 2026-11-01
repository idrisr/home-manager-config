{ ... }: {
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      app-notifications = "no-clipboard-copy";
      confirm-close-surface = false;
      font-family = "JetBrainsMono Nerd Font";
      font-size = 10;
      scrollback-limit = 10000;
      window-decoration = true;
      window-padding-x = 5;
      window-padding-y = 5;
    };
  };
}
