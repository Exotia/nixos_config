{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Exotia";
      user.email = "ole_peters@gmx.com";
      init.defaultBranch = "main";
    };
  };
}
