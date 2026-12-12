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
    }
    # STAR rovers (wiki "SSH config übernehmen"). Private key ~/.ssh/rovers is placed by hand, never in the store.
    // builtins.mapAttrs (_: ip: {
      hostname = ip;
      user = "star";
      forwardAgent = true;
      identityFile = "~/.ssh/rovers";
    }) {
      gatepi = "192.168.178.1";
      # Merope
      m_bema = "192.168.178.16";
      m_arm = "192.168.178.17";
      m_navi = "192.168.178.18";
      m_navi2 = "192.168.178.23";
      # Asterope
      a_primary = "192.168.178.26";
      a_arm = "192.168.178.27";
      a_secondary = "192.168.178.25";
      a_navi = "192.168.178.33";
      a_jetson = "192.168.178.25"; # current Jetson, to be replaced
      a_tx2 = "192.168.178.53"; # refurbished TX2
    };
  };
}
