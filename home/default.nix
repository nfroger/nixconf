{ pkgs
, lib
, ...
}:

{
  imports = [
    ./claude-code.nix
    ./git.nix
    ./gpg.nix
    ./nvim.nix
    ./shell.nix
    ./ssh.nix
  ];

  home.stateVersion = lib.mkDefault "18.09";

  home.sessionVariables = {
    EDITOR = "vim";
    VISUAL = "vim";
    CLIFF_FIT_WIDTH = "1"; # for OpenStack CLI table width
    AWS_EC2_METADATA_DISABLED = "true";

    IDEA_JDK = "${pkgs.jdk}/lib/openjdk";
  };
}
