{ pkgs, ... }:

{
  # Headless dev VM (Ubuntu or another non-NixOS Linux) managed with standalone
  # home-manager. Docker, Nix and the login shell are installed by the
  # bootstrap script, not here.
  #
  # Keys are local to this VM (no agent forwarding), so AI agents keep working
  # while no SSH session is open:
  # - SSH: a key in ~/.ssh (RSA or ECDSA P-384), without passphrase, registered
  #   on GitLab. No agent is needed.
  # - Commit signing: a dedicated GPG signing subkey, without passphrase, imported
  #   alone (gpg --export-secret-subkeys '<subkey-fpr>!'). Revoke it on its own
  #   if the VM is compromised.

  imports = [
    ../../../home

    ../../../home/packages/dev.nix
    ../../../home/packages/kubernetes.nix
    ../../../home/packages/tools.nix
  ];

  home = {
    username = "nicolas";
    homeDirectory = "/home/nicolas";
    stateVersion = "26.11";
  };

  # Ghostty sends TERM=xterm-ghostty over SSH, which Ubuntu's terminfo lacks.
  home.packages = [ pkgs.ghostty.terminfo ];

  targets.genericLinux.enable = true;
  programs.home-manager.enable = true;

  # TODO: fingerprint of the devbox signing subkey (shared by all devboxes, or
  # override per machine). The trailing "!" makes gpg
  # use exactly this subkey instead of picking the newest one.
  programs.git.signing.key = "REPLACE-WITH-DEVBOX-SUBKEY-FINGERPRINT!";

  # No desktop on this VM; only used if a GPG operation still asks for a passphrase.
  services.gpg-agent.pinentry.package = pkgs.pinentry-curses;
}
