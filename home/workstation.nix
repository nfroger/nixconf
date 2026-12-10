{ config
, lib
, ...
}:

{
  # Physical machines: the GPG/SSH keys live on the YubiKey, and these machines
  # are where SSH sessions to the infrastructure start from.

  imports = [
    ./packages/tools-workstation.nix
  ];

  services.gpg-agent.enableSshSupport = true;
  home.sessionVariablesExtra = ''
    export SSH_AUTH_SOCK="$(${config.programs.gpg.package}/bin/gpgconf --list-dirs agent-ssh-socket)"
  '';

  programs.ssh.settings = {
    "*.kektus.xyz" = {
      User = "root";
    };

    # CRI
    "fw-cri" = {
      HostName = "91.243.117.1";
      User = "root";
    };
    "sw-core-cri" = {
      HostName = "192.168.200.240";
      User = "manager";
      HostKeyAlgorithms = "+ssh-rsa";
      KexAlgorithms = "diffie-hellman-group14-sha1";
    };
    "os-bastion" = {
      Hostname = "bastion.iaas.cri.epita.fr";
      User = "root";
      Port = 2222;
    };
    "play-bastion" = {
      HostName = "bastion.cri-playground.iaas.epita.fr";
      User = "root";
    };
    "lre-bastion" = {
      HostName = "admin-svc.lre.iaas.epita.fr";
      User = "root";
    };
    "callisto" = {
      HostName = "10.201.4.10";
      User = "nicolas";
      ProxyJump = "fw-cri";
    };

    "ssh.cri.epita.fr" = lib.hm.dag.entryBefore [ "*.cri.epita.fr" ] {
      ProxyJump = "none";
      GSSAPIAuthentication = "yes";
      GSSAPIDelegateCredentials = "yes";
    };

    "*.cri.epita.fr" = {
      User = "root";
    };
    "*.forge.epita.fr" = {
      User = "root";
    };
    "*.cri.openstack.epita.fr" = {
      ProxyJump = "os-bastion";
      User = "root";
    };
    "*.cri_playground.openstack.epita.fr" = {
      ProxyJump = "play-bastion";
      User = "root";
    };
    "forge-dev" = {
      HostName = "nico-dev.cri_playground.openstack.epita.fr";
      ProxyJump = "play-bastion";
      User = "nicolas";
      ForwardAgent = "yes";
      RemoteForward = "/run/user/1001/gnupg/S.gpg-agent /Users/nicolas/.gnupg/S.gpg-agent";
      ExitOnForwardFailure = "yes";
    };
    # Devbox with its own local keys (see hosts/home/nico-dev-2): no agent
    # forwarding, so AI agents keep working when no session is open.
    "forge-dev2" = {
      HostName = "nico-dev-2.cri_playground.openstack.epita.fr";
      ProxyJump = "play-bastion";
      User = "nicolas";
    };
    "mercury" = {
      HostName = "10.10.220.10";
      User = "nicolas";
      ForwardAgent = "yes";
      RemoteForward = "/run/user/1001/gnupg/S.gpg-agent /Users/nicolas/.gnupg/S.gpg-agent.extra";
      ExitOnForwardFailure = "yes";
    };
    "*.lre.openstack.epita.fr" = {
      ProxyJump = "lre-bastion";
      User = "root";
    };
  };
}
