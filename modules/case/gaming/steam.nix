{...}: {
  flake.nixosModules.gaming = {pkgs, ...}:{
    programs.steam = {
      enable = true;
      package = pkgs.steam.override {
        extraEnv = {
          OBS_VKCAPTURE = true;
        };
        extraLibraries = p: with p; [
          usbutils
        ];
      };
      gamescopeSession.enable = true;
      extest.enable = true;
      remotePlay.openFirewall = true;
      extraPackages = with pkgs; [
        hidapi
      ];
    };

    programs.gamescope = {
      enable = true;
      capSysNice = true;
    };

    programs.gamemode.enable = true;
  };
}
