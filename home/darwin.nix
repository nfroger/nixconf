{ pkgs, ... }:

{
  imports = [
    ./workstation.nix
  ];

  services.gpg-agent.pinentry.package = pkgs.pinentry_mac;

  # Ghostty is installed outside Nix; only manage its config.
  programs.ghostty = {
    enable = true;
    package = null;
    settings = {
      # Install the xterm-ghostty terminfo on SSH hosts, falling back to
      # xterm-256color when that fails.
      shell-integration-features = "ssh-env,ssh-terminfo";
    };
  };
}
