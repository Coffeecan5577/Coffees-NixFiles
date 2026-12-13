{
  flake.modules.homeManager.desktop-hyprland = {lib, ...}: let
    lua = lib.generators.mkLuaInline;
    # Helper: one hl.window_rule({ match = { class = ... }, <effects> })
    classRule = class: effects: {match.class = class;} // effects;
  in {
    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false; # UWSM manages the session
      # Hyprland 0.57+ only reads ~/.config/hypr/hyprland.lua
      configType = "lua";
      settings = {
        # Lua locals (rendered as `local <name> = ...`)
        mainMod._var = "SUPER";
        terminal._var = "ghostty";
        fileManager._var = "ghostty -e sh -c 'superfile'";
        browser._var = "librewolf";
        menu._var = "wofi";

        env = [
          {_args = ["NIXOS_OZONE_WL" "1"];}
          {_args = ["XDG_CURRENT_DESKTOP" "Hyprland"];}
          {_args = ["XDG_SESSION_TYPE" "wayland"];}
          {_args = ["XDG_SESSION_DESKTOP" "Hyprland"];}
          {_args = ["QT_QPA_PLATFORM" "wayland"];}
          {_args = ["XDG_SCREENSHOTS_DIR" (lua ''os.getenv("HOME") .. "/Pictures/Screenshots"'')];}
        ];

        monitor = {
          output = "eDP-1";
          mode = "1920x1200@120";
          position = "auto";
          scale = 1;
        };

        on = {
          _args = [
            "hyprland.start"
            (lua ''
              function()
                hl.exec_cmd("waybar")
                hl.exec_cmd("wl-paste --type text --watch cliphist store")
                hl.exec_cmd("wl-paste --type image --watch cliphist store")
                hl.exec_cmd("hyprpaper")
                hl.exec_cmd("lookapp")
              end'')
          ];
        };

        config = {
          general = {
            gaps_in = 0;
            gaps_out = 0;
            border_size = 5;
            col = {
              active_border = {
                colors = ["rgba(c8f1ffff)" "rgba(c8f1ffff)"];
                angle = 45;
              };
              inactive_border = "rgba(3c3836ff)";
            };
            resize_on_border = true;
            allow_tearing = false;
            layout = "master";
          };
          decoration = {
            rounding = 1;
            active_opacity = 1.0;
            inactive_opacity = 1.0;
            shadow.enabled = false;
            blur.enabled = false;
          };
          animations.enabled = true;
          input = {
            kb_layout = "us";
            kb_options = "grp:caps_toggle";
          };
          dwindle = {
            preserve_split = true;
            smart_split = true;
          };
          master = {
            new_status = "slave";
            new_on_top = true;
            mfact = 0.5;
          };
          misc = {
            force_default_wallpaper = 0;
            disable_hyprland_logo = true;
          };
        };

        window_rule = [
          # Floating windows
          (classRule "^(mpv|imv|showmethekey-gtk)$" {float = true;})
          # ShowMeTheKey
          (classRule "^(showmethekey-gtk)$" {
            move = [990 60];
            size = [900 170];
            pin = true;
            no_initial_focus = true;
            border_size = 0;
            no_focus = true;
          })
          # Workspace assignments
          (classRule "^(librewolf)$" {workspace = "1";})
          (classRule "^(superfile)$" {workspace = "2";})
          (classRule "^(ghostty)$" {workspace = "3";})
          (classRule "^(obsidian)$" {workspace = "4";})
          (classRule "^(btop-rocm)$" {workspace = "5";})
          (classRule "^(nixdatifier)$" {workspace = "6";})
          (classRule "^(zed-editor)$" {workspace = "7";})
          (classRule "^(keepassxc)$" {workspace = "8";})
          (classRule "^(gitkraken)$" {workspace = "9";})
          # Suppress maximize requests
          (classRule ".*" {suppress_event = "maximize";})
          # Empty XWayland helper windows
          {
            match = {
              class = "^$";
              title = "^$";
            };
            no_focus = true;
          }
          # XWaylandVideoBridge
          (classRule "^(xwaylandvideobridge)$" {
            opacity = "0.0 override";
            no_anim = true;
            no_initial_focus = true;
            max_size = "1 1";
            no_blur = true;
            no_focus = true;
          })
        ];

        workspace_rule = [
          {
            workspace = "w[tv1]";
            gaps_out = 0;
            gaps_in = 0;
          }
          {
            workspace = "f[1]";
            gaps_out = 0;
            gaps_in = 0;
          }
        ];
      };
    };
  };
}
