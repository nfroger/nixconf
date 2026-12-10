{ pkgs, ... }:

{
  imports = [
    ./gui
    ./workstation.nix
  ];

  services.gpg-agent.pinentry.package = pkgs.pinentry-gnome3;
}
