{
  programs.git = {
    enable = true;
    settings.user = {
      name = "Craig";
      email = "boardmanzuz+git@gmail.com";
    };
    aliases = {
      l = "log --oneline --graph --all --decorate";
    };
  };
}
