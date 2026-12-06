{ ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "gitlab.star-dresden.de" = {
        hostname = "gitlab.star-dresden.de";
        user = "git";                   # Git as user
        port = 11022;
        identityFile = "~/.ssh/gitlab"; # private key (not .pub)
        addressFamily = "inet";         # force IPv4
      };
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/github";
        addressFamily = "inet";
      };
    };
  };
}
