{ pkgs, ... }: {

  home-manager.users.jaysa.imports = [ ../home/graphical.nix ];

  services.displayManager.regreet.enable = true;
  programs.sway.enable = true; # need to enable in system file for regreet to pick it up
  services.printing.enable = true;
  services.avahi = {
    # for my XP-4105
    enable = true;
    nssmdns4 = true;
  };
  hardware.printers = {
    ensurePrinters = [
      {
        name = "EPSON_XP4100";
        deviceUri = "ipp://EPSON3217EE.local/ipp/print";
        model = "everywhere";
      }
    ];
    ensureDefaultPrinter = "EPSON_XP4100";
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = [ pkgs.fcitx5-mozc ];
      settings = {
        inputMethod = {
          GroupOrder."0" = "Default";
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "mozc";
          };
          "Groups/0/Items/0".Name = "keyboard-us";
          "Groups/0/Items/1".Name = "mozc";
        };
        globalOptions."Hotkey/TriggerKeys"."0" = "Alt+space";
      };
    };
  };

  # The portal service runs with a stripped-down PATH, so the default monitor
  # choosers (wofi/rofi/slurp from the user profile) are never found and every
  # screenshare request fails with "no output found". Point it at slurp by
  # absolute store path instead.
  xdg.portal.wlr.settings.screencast = {
    chooser_type = "simple";
    chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";
  };
  fonts.packages = with pkgs; [
    nerd-fonts.blex-mono
    noto-fonts-color-emoji
  ];

}
