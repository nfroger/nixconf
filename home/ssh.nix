{ lib, ... }:

{
  # SSH client config shared by every host. Workstation-only hosts (bastions,
  # network gear, personal machines) live in ./workstation.nix.
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        ForwardAgent = "no";
        ControlMaster = "yes";
        ControlPath = "~/.ssh/master-%r@%n:%p";
        ControlPersist = "10m";
        ServerAliveInterval = 0;
        ServerAliveCountMax = 3;
        Compression = "no";
        AddKeysToAgent = "no";
        HashKnownHosts = "no";
        UserKnownHostsFile = "~/.ssh/known_hosts";
      };

      "gitlab.cri.epita.fr" = lib.hm.dag.entryBefore [ "*.cri.epita.fr" ] {
        ProxyJump = "none";
        GSSAPIAuthentication = "yes";
      };
      "git.forge.epita.fr" = lib.hm.dag.entryBefore [ "*.forge.epita.fr" ] {
        ProxyJump = "none";
        GSSAPIAuthentication = "yes";
      };
      "git.exam.forge.epita.fr" = lib.hm.dag.entryBefore [ "*.forge.epita.fr" ] {
        ProxyJump = "none";
        GSSAPIAuthentication = "yes";
      };
    };
  };
}
