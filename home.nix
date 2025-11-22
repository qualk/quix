{ home, pkgs, ... }:
{
  programs = {
    git = {
      enable = true;
      lfs.enable = true;
      package = pkgs.gitFull;
      settings = {
      	# me!
        user.name = "qualk";
        user.email = "qualk@qualk.xyz";

        # qol
        merge.conflictstyle = "diff3";
        commit.verbose = true;
        help.autocorrect = "prompt";
        core.pager = "delta";
        diff.algorithm = "histogram";
        branch.sort = "-committerdate";
        advice.defaultBranchName = false;

        # data corruption prevention
        transfer.fsckobjects = true;
        fetch.fsckobjects = true;
        receive.fsckObjects = true;

        # submodule stuff
	    status.submoduleSummary = true;
    	diff.submodule = "log";
    	submodule.recurse = true;
      };
    };

    # git-credential-oauth.enable = true;
    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };

    difftastic = {
      enable = true;
      git.enable = true;
      git.diffToolMode = true;
    };


    fzf = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
    };

    fd.enable = true;
	fd.ignores = [
	  ".git/"
	];

	bat.enable = true;

	eza = {
	  enable = true;
	  enableBashIntegration = true;
	  enableFishIntegration = true;
	  git = true;
	  icons = "auto";
	};

    ripgrep.enable = true;

    tealdeer.enable = true;

    zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
    };

    starship = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
    };

    fish = {
      enable = true;
      interactiveShellInit = "macchina";
    };

    micro = {
      enable = true;
      package = pkgs.micro-with-wl-clipboard;
      settings = {
      	mkparents = true;
      	softwrap = true;
      	tabstospaces = true;
      	clipboard = "external";
      };
    };

    gemini-cli.enable = true;
  };

  home.packages = with pkgs; [
  	kdePackages.kate
  	macchina
  	btop
  	fastfetch
  	smassh
  ];

  home.sessionVariables = {
  	EDITOR = "micro";
  };

  home.stateVersion = "25.05";
}
