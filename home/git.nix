{ lib, ... }:

{
  programs.git = {
    enable = true;
    signing = {
      signByDefault = true;
      # Primary key; its signing subkey lives on the YubiKey. Hosts without the
      # YubiKey override this with their own local subkey.
      key = lib.mkDefault "00BD4B2A4EBA035CC102E0B5B7D7C14018816976";
    };
    settings = {
      user = {
        name = "Nicolas Froger";
        email = "nicolas@kektus.fr";
      };
      format.signOff = true;
      pager.branch = false;
      pull.rebase = true;

      init.defaultBranch = "main";
      push.autoSetupRemote = true;
      fetch = {
        prune = true;
        pruneTags = true;
      };
      rebase = {
        autoStash = true;
        autoSquash = true;
        updateRefs = true;
      };
      rerere.enabled = true;
      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicPrefix = true;
      };
      merge = {
        ff = "only";
        conflictStyle = "zdiff3";
      };
      commit.verbose = true;
      branch.sort = "-committerdate";
      tag.sort = "version:refname";
      column.ui = "auto";
      help.autocorrect = "prompt";
    };
    ignores = [
      ".direnv"
      ".DS_Store"
      "*.swp"
      ".claude/settings.local.json"
    ];
    lfs.enable = true;
    includes =
      map
        (dir: {
          condition = "gitdir:~/Documents/${dir}/";
          contents.user.email = "nico@cri.epita.fr";
        }) [ "cri" "forge" "teachings" ]
      ++ [
        {
          condition = "gitdir:~/Documents/epita/";
          contents.user.email = "nicolas.froger@epita.fr";
        }
      ];
  };
}
