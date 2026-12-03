{ pkgs, config, ... }:
let
  theme = import ./theme.nix;
in
{
  wayland.windowManager.sway = {
    enable = true;
    config = {
      #input."type:keyboard".xkb_options = "altwin:swap_alt_win"; #thinkpad W540 keyboard quirk... but then i didnt need it? weird
      input."type:touchpad" = {
        tap = "enabled";
        dwt = "disabled"; # lets you use touchpad while typing, for video games mostly
        click_method = "button_areas";
      };
      output = {
        "*".bg = "${./wallpapers/slime-rancher-2-chaos.png} fill";
        # arini monitor order
        "LG Electronics LG ULTRAGEAR 0x00000505".position = "0 0";
        "LG Electronics LG ULTRAGEAR 601BNNW2T639".position = "2560 0";
        "BOE 0x0BCA Unknown" = {
          scale = "1.5"; # scaling on venus (framework 13 display)
          position = "5210 0";
        };
      };
      workspaceOutputAssign = [
        {
          workspace = "1";
          output = "LG Electronics LG ULTRAGEAR 0x00000505"; # arini monitor 1
        }
        {
          workspace = "2";
          output = "LG Electronics LG ULTRAGEAR 601BNNW2T639"; # arini monitor 2
        }
      ];
      modifier = "Mod4";
      window = {
        titlebar = false;
      };
      gaps = {
        inner = 8;
        outer = 0;
      };
      bars = [ ]; # to disable swaybar cuz i use waybar
      startup = [
        # -L 300 makes it taller than the default
        { command = "wvkbd-mobintl --hidden -L 300"; }
        { command = "nwg-drawer -r -term foot"; }
        { command = "fcitx5 -d"; }
      ];
      colors = {
        focused = {
          border = theme.colors.hash.fg;
          background = theme.colors.hash.bg;
          text = theme.colors.hash.fg;
          indicator = theme.colors.hash.green;
          childBorder = theme.colors.hash.accent;
        };
        unfocused = {
          border = theme.colors.hash.muted;
          childBorder = theme.colors.hash.muted;
          background = theme.colors.hash.bg;
          text = theme.colors.hash.fg;
          indicator = theme.colors.hash.green;
        };
      };
      keybindings =
        let
          mod = config.wayland.windowManager.sway.config.modifier;
        in
        {
          "${mod}+q" = "exec foot"; # i like opening terminals with 1 hand
          "${mod}+g" = "exec firefox"; # saves me 1 keypress. just muscle memory now
          "${mod}+u" = "exec signal-desktop"; # saves me 1 keypress for fuzzel + s
          "${mod}+m" = "exec element-desktop";
          "${mod}+c" = "kill"; # i like closing stuff with 1 hand
          "${mod}+d" = "exec nwg-drawer -term foot";
          "${mod}+z" = "exec halloy";
          "${mod}+F12" = "exec pkill -SIGRTMIN -x wvkbd-mobintl"; # steam deck: show/hide on-screen keyboard"

          "Control+space" = "exec pkill -USR2 -xf handy";

          # framework 13 media keys
          "--locked XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "--locked XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
          "--locked XF86AudioRaiseVolume" = "exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
          "--locked XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          "--locked XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
          "--locked XF86MonBrightnessUp" = "exec brightnessctl set 5%+";

          "Print" = "exec grimshot save output ~/Pictures/screenshots/$(date+%Y-%m-%d_%H-%M-%S).png"; # full screen screenshot
          "${mod}+Shift+s" = "exec grimshot copy area";

          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";

          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";

          "${mod}+b" = "splith";
          "${mod}+v" = "splitv";
          "${mod}+f" = "fullscreen toggle";
          "${mod}+a" = "focus parent";

          "${mod}+s" = "layout stacking";
          "${mod}+w" = "layout tabbed";
          "${mod}+e" = "layout toggle split";

          "${mod}+Shift+space" = "floating toggle";
          "${mod}+space" = "focus mode_toggle";

          #these are mostly for steam deck
          "${mod}+Right" = "exec ${pkgs.writeShellScript "ws-right" ''
            n=$(${pkgs.sway}/bin/swaymsg -t get_workspaces | ${pkgs.jq}/bin/jq '.[] | select(.focused).num')
            ${pkgs.sway}/bin/swaymsg workspace number $(( n >= 10 ? 1 : n + 1 ))
          ''}";
          "${mod}+Left" = "exec ${pkgs.writeShellScript "ws-left" ''
            n=$(${pkgs.sway}/bin/swaymsg -t get_workspaces | ${pkgs.jq}/bin/jq '.[] | select(.focused).num')
            ${pkgs.sway}/bin/swaymsg workspace number $(( n <= 1 ? 10 : n - 1 ))
          ''}";

          "${mod}+1" = "workspace number 1";
          "${mod}+2" = "workspace number 2";
          "${mod}+3" = "workspace number 3";
          "${mod}+4" = "workspace number 4";
          "${mod}+5" = "workspace number 5";
          "${mod}+6" = "workspace number 6";
          "${mod}+7" = "workspace number 7";
          "${mod}+8" = "workspace number 8";
          "${mod}+9" = "workspace number 9";
          "${mod}+0" = "workspace number 10";

          "${mod}+Shift+1" = "move container to workspace number 1";
          "${mod}+Shift+2" = "move container to workspace number 2";
          "${mod}+Shift+3" = "move container to workspace number 3";
          "${mod}+Shift+4" = "move container to workspace number 4";
          "${mod}+Shift+5" = "move container to workspace number 5";
          "${mod}+Shift+6" = "move container to workspace number 6";
          "${mod}+Shift+7" = "move container to workspace number 7";
          "${mod}+Shift+8" = "move container to workspace number 8";
          "${mod}+Shift+9" = "move container to workspace number 9";
          "${mod}+Shift+0" = "move container to workspace number 10";

          "${mod}+Shift+minus" = "move scratchpad";
          "${mod}+minus" = "scratchpad show";

          "${mod}+Shift+c" = "reload";
          "${mod}+Shift+e" = "swaymsg exit";
          "${mod}+r" = "mode resize";
        };
    };
  };
}
