{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "jounaidr";
        email = "52418954+jounaidr@users.noreply.github.com";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };
}
