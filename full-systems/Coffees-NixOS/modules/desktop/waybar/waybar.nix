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
          modules-right = ["network" "custom/weather" "pulseaudio" "battery" "custom/diskfree" "clock"];
          "hyprland/workspaces" = {
            disable-scroll = true;
            show-special = true;
            special-visible-only = true;
            all-outputs = false;
            format = "{icon}";
            format-icons = {
              "1" = "󰈹";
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

          "clock" = {
            format = "󰃭 {:%m.%d.%Y - %H:%M}";
            format-alt = "󰃭 {:%A, %B %d at %R}";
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
