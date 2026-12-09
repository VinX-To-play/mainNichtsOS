{...}: {

  flake.nixosModules.greetd = {pkgs, lib, ... }: {
    services.displayManager.ly.enable = lib.mkForce false;

    services.greetd = {
      enable = true;
      settings.default_session = {
        command = "${pkgs.regreet}/bin/regreet";
      };
    };
    environment.systemPackages = with pkgs; [
        wvkbd
      ];
  };
}
