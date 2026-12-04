_: {
  homebrew = {
    enable = true;
    brews = [
      "doctl"
      "beads"
    ];
    casks = [
      # Development Tools
      "ghostty"
      # visual-studio-code: now managed by nix (programs.vscode in modules/home-manager/vscode.nix)
      # zed: app kept as cask here, but settings/extensions managed by nix (programs.zed-editor, package=null)
      "zed"

      # Communication Tools
      "telegram"

      # Utility Tools
      # "syncthing"
      "obsidian"
      "font-jetbrains-mono-nerd-font"

      # Entertainment Tools
      "vlc"

      # Productivity Tools
      "raycast"

      # Browsers
      "google-chrome"
    ];
    onActivation = {
      autoUpdate = true;
      upgrade = true;
    };

    # These app IDs are from using the mas CLI app
    # mas = mac app store
    # https://github.com/mas-cli/mas
    #
    # $ nix shell nixpkgs#mas
    # $ mas search <app name>
    #
    # If you have previously added these apps to your Mac App Store profile (but not installed them on this system),
    # you may receive an error message "Redownload Unavailable with This Apple ID".
    # This message is safe to ignore. (https://github.com/dustinlyons/nixos-config/issues/83)

    masApps = {
      # "1password" = 1333542190;
      # Xcode = 497799835;
      # RunCat = 1429033973;
    };
  };
}
