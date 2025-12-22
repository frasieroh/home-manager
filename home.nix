{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "ofrasier";
  home.homeDirectory = "/home/ofrasier";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.11"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello
    pkgs.neovim
    pkgs.ripgrep
    pkgs.zsh
    pkgs.tmux
    pkgs.zimfw

    # language servers
    pkgs.lua-language-server
    pkgs.nil
    pkgs.shellcheck
    pkgs.bash-language-server

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file =
    let
      clonePath = "${config.home.homeDirectory}/.config/home-manager";
    in
    {
      # # Building this configuration will create a copy of 'dotfiles/screenrc' in
      # # the Nix store. Activating the configuration will then make '~/.screenrc' a
      # # symlink to the Nix store copy.
      # ".screenrc".source = dotfiles/screenrc;
      # # You can also set the file content immediately.
      # ".gradle/gradle.properties".text = ''
      #   org.gradle.console=verbose
      #   org.gradle.daemon.idletimeout=3600000
      # '';
      ".config/nvim" = {
        source = config.lib.file.mkOutOfStoreSymlink "${clonePath}/nvim";
        recursive = true;
      };
      ".zprofile".source = config.lib.file.mkOutOfStoreSymlink "${clonePath}/.zprofile";
      ".tmux.conf".source = config.lib.file.mkOutOfStoreSymlink "${clonePath}/.tmux.conf";
      ".editorconfig".source = config.lib.file.mkOutOfStoreSymlink "${clonePath}/.editorconfig";
      ".my-zshenv".source = ./.my-zshenv;
      ".my-zshrc".source = ./.my-zshrc;
    };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/ofrasier/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    # Enables the standard Zsh completion system
    enableCompletion = true;

    # Optional: Enable history-based autosuggestions
    autosuggestion.enable = true;

    # Optional: Enable syntax highlighting
    # syntaxHighlighting.enable = true;

    # Recommended: Include the specific nix-zsh-completions project
    plugins = [
      {
        name = "zsh-vi-mode";
        src = pkgs.fetchFromGitHub {
          owner = "jeffreytse";
          repo = "zsh-vi-mode";
          # Use a specific version/commit hash
          rev = "f01ced38ba12e1d2098bb96b64a20cfe30dd622b";
          hash = "sha256-v9BH9+fFP7qkXYn61khXykcaiNnxEcsQpCgVKJuD+KU";
        };
      }
    ];

    initContent = (builtins.readFile ./.my-zshrc);
    envExtra = (builtins.readFile ./.my-zshenv);
  };
}
