{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ansible
    awscli2
    claude-code
    coreutils
    dive
    dos2unix
    glab
    gh
    gnutar
    herdr
    herdr-core
    inetutils
    ipcalc
    jq
    mtr
    openbao
    #openldap
    openssl
    opensshWithKerberos
    opentofu
    packer
    parallel
    postgresql
    pv
    pwgen
    rclone
    tcpdump
    tree
    watch
  ];
}
