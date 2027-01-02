{
  flake.modules.homeManager.desktop-waybar = {
    programs.waybar = {
      enable = true;
      style = ./style.css;
      settings = {
        mainBar = {
          layer = "top";
          position = "top";
          height = 40;
          modules-left = ["hyprland/workspaces"];
          modules-center = ["hyprland/window"];
          modules-right = ["network" "custom/weather" "pulseaudio" "battery" "custom/diskfree" "group/power"];
          "hyprland/workspaces" = {
            disable-scroll = true;
            show-special = true;
            special-visible-only = true;
            all-outputs = false;
            format = "{icon}";
            format-icons = {
              "1" = "";
              "2" = "󰪶";
              "3" = "";
              "4" = "󰎞";
              "5" = "󰗶";
              "6" = "󱄅";
              "7" = "󱃖";
              "8" = "󰟵";
              "9" = "";
              "10" = "󰨇";
              "11" = "󱇱";
              "12" = "";
              "13" = "";
            };
            persistent-workspaces = {
              "*" = 9;
            };
          };
          "network" = {
            #  "interface":
            "interval" = 10;
            #  "family":
            "format" = "󰤨";
            "format-ethernet" = "󰈀";
            "format-wifi" = "{icon}";
            #  "format-linked":
            "format-disconnected" = "󰤯";
            "format-disabled" = "󰤮";
            #  "format-alt":
            "format-icons" = [
              "󰤟"
              "󰤢"
              "󰤥"
              "󰤨"
            ];
            #  "rotate":
            "min-length" = 2;
            "max-length" = 2;
            #  "on-click": "kitty -e ~/.config/waybar/scripts/network.sh",
            #  "on-click-middle":
            #  "on-click-right": "nmcli radio wifi off && notify-send 'Wi-Fi Disabled' -r 1125",
            #  "on-scroll-up":
            #  "on-scroll-down":
            #  "smooth-scrolling-threshold":
            #  "tooltip":
            "tooltip-format" = "Gateway: {gwaddr}";
            "tooltip-format-ethernet" = "Interface: {ifname}";
            "tooltip-format-wifi" = "Network: {essid}\nIP Addr: {ipaddr}/{cidr}\nStrength: {signalStrength}%\nFrequency: {frequency} GHz";
            "tooltip-format-disconnected" = "Wi-Fi Disconnected";
            "tooltip-format-disabled" = "Wi-Fi Disabled";
          };

          "custom/weather" = {
            format = " {} ";
            exec = "curl -s 'wttr.in/Gruver?format=2'"; # Formatting options were format=%c %h %t %w
            interval = 300;
            class = "weather";
          };

          "pulseaudio" = {
            format = "{icon} {volume}%";
            format-bluetooth = "{icon} {volume}% ";
            format-muted = "";
            format-icons = {
              "headphones" = "";
              "handsfree" = "";
              "headset" = "";
              "phone" = "";
              "portable" = "";
              "car" = "";
              "default" = ["" ""];
            };
            on-click = "pavucontrol";
          };

          "battery" = {
            states = {
              warning = 30;
              critical = 15;
            };
            format = "{icon} {capacity}%";
            format-charging = " {capacity}%";
            format-alt = "{time} {icon}";
            format-icons = ["" "" "" "" ""];
          };

          "group/power" = {
            orientation = "inherit";
            drawer = {
              transition-duration = 300;
              transition-left-to-right = false; # slide out toward the left, since the button is at the right edge
              children-class = "power-child";
            };
            # The first module is the always-visible button. The rest are hidden until it's clicked.
            modules = ["custom/power" "custom/lock" "custom/logout" "custom/reboot" "custom/shutdown"];
          };

          "custom/power" = {
            format = "󰐥"; # swap in your custom icon here
            tooltip = false;
          };

          "custom/lock" = {
            format = "󰌾";
            tooltip-format = "Lock";
            on-click = "hyprlock";
          };

          "custom/logout" = {
            format = "󰍃";
            tooltip-format = "Logout";
            on-click = "uwsm stop";
          };

          "custom/reboot" = {
            format = "󰜉";
            tooltip-format = "Restart";
            on-click = "systemctl reboot";
          };

          "custom/shutdown" = {
            format = "󰐥";
            tooltip-format = "Shut Down";
            on-click = "systemctl poweroff";
          };

          "custom/diskfree" = {
            format = "󱁋 Disk: {} used";
            interval = 300;
            max-length = 20;
            exec = "df --total -hl | grep 'cryptroot' | awk '{print $5}'";
          };
        };
      };
    };
  };
}
