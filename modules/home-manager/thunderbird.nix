{ pkgs, ... }: {
  programs.thunderbird = {
    enable = pkgs.stdenv.hostPlatform.isLinux;

    profiles.default = {
      isDefault = true;
    };
  };
}
