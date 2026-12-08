# modules/shell/fastfetch.nix
# Boxed fastfetch layout, adapted from DanielTallon/nixed (modules/shell/fastfetch).
{
  flake.modules.homeManager.shell-fastfetch =
    { lib, ... }:
    let
      # The "move the cursor" codes in this layout need a real ESC character.
      # Nix strings have no \u escape, so build it once from JSON.
      esc = builtins.fromJSON ''"\u001b"'';
      # Nerd Font icons for the command rows, written as JSON escapes too.
      # nf-md-cake_variant (the OS Age icon)
      cakeIcon = builtins.fromJSON ''"\uDB80\uDCEB"'';
      gitIcon = builtins.fromJSON ''"\uDB80\uDEA2"''; # nf-md-git
      nixIcon = builtins.fromJSON ''"\uF313"''; # nf-linux-nixos

      line = char: lib.strings.concatStrings (lib.genList (_: char) 70);

      # One row inside a colored box. The label is padded to 10 characters.
      row = color: label: "║{#${color}}│ {icon}  ${lib.strings.fixedWidthString 10 " " label}│{$4}│{#keys}║{$2}";

      # Top and bottom edge of a colored box. `back` is how far the cursor
      # moves left so the title sits inside the edge; it is tuned by hand
      # per title, so it is passed in instead of calculated.
      boxTop = color: title: back: {
        type = "custom";
        key = "║{#${color}}┌──────────────┬{$1}┐{#keys}║${esc}[${toString back}D";
        format = "{#bright_${color}} ${title} ";
      };
      boxBottom = color: {
        type = "custom";
        key = "║{#${color}}└──────────────┴{$1}┘{#keys}║";
        format = "";
      };
    in
    {
      programs.fastfetch = {
        enable = true;

        settings = {
          logo = {
            type = "kitty-direct";
            source = "~/Coffees-NixFiles/full-systems/Coffees-NixOS/modules/shell/fastfetch-icons/Nix-Logo.png";
            width = 30;
            height = 15;
            padding = {
              top = 1;
              left = 2;
            };
          };

          display = {
            color.keys = "blue";
            separator = "";
            brightColor = false;
            # Reusable pieces, referenced in the rows below as {$1} ... {$5}
            constants = [
              (line "─") # {$1} inner horizontal line
              "${esc}[71D" # {$2} cursor left 71
              "${esc}[71C" # {$3} cursor right 71
              "${esc}[70C" # {$4} cursor right 70
              (line "═") # {$5} outer horizontal line
            ];
          };

          modules = [
            "break"

            # Top border and title bar
            {
              type = "version";
              key = "╔═══════════════╦═{$5}╗${esc}[55D";
              format = "${esc}[1m{#keys} {1} - {2} ";
            }
            {
              type = "os";
              key = "║  {icon}  ${esc}[s{sysname}${esc}[u${esc}[10C║{$3}║{$2}";
            }
            {
              type = "kernel";
              key = "║  {icon}  Kernel    ║{$3}║{$2}";
            }
            {
              type = "datetime";
              key = "║  {icon}  Fetched   ║{$3}║{$2}";
              format = "{year}-{month-pretty}-{day-pretty} {hour-pretty}:{minute-pretty}:{second-pretty} {timezone-name}";
            }

            # Hardware
            (boxTop "cyan" "Hardware" 50)
            {
              type = "memory";
              key = row "cyan" "RAM";
            }
            {
              type = "cpu";
              key = row "cyan" "CPU";
              showPeCoreCount = true;
            }
            {
              type = "gpu";
              key = row "cyan" "GPU";
            }
            {
              type = "disk";
              key = row "cyan" "Disk";
              format = "{size-used} / {size-total} ({size-percentage}) - {filesystem}";
            }
            {
              type = "battery";
              key = row "cyan" "Battery";
            }
            (boxBottom "cyan")

            # Desktop
            (boxTop "green" "Desktop" 49)
            {
              type = "de";
              key = row "green" "Desktop";
            }
            {
              type = "wm";
              key = row "green" "Session";
            }
            {
              type = "display";
              key = row "green" "Display";
              compactType = "original-with-refresh-rate";
            }
            {
              type = "gpu";
              key = row "green" "G-Driver";
              format = "{driver}";
            }
            (boxBottom "green")

            # Terminal
            (boxTop "yellow" "Terminal" 50)
            {
              type = "shell";
              key = row "yellow" "Shell";
            }
            {
              type = "terminal";
              key = row "yellow" "Terminal";
            }
            {
              type = "terminalfont";
              key = row "yellow" "Term Font";
            }
            {
              type = "packages";
              key = row "yellow" "Packages";
            }
            (boxBottom "yellow")

            # Development (trimmed from the original; add rows in the same style)
            (boxTop "red" "Development" 51)
            {
              type = "command";
              keyIcon = nixIcon;
              key = row "red" "Nix";
              text = "command -v nix >/dev/null && nix --version | cut -d' ' -f3";
              format = "nix {}";
            }
            {
              type = "command";
              keyIcon = gitIcon;
              key = row "red" "Git";
              text = "command -v git >/dev/null && git version";
              format = "git {~12}";
            }
            {
              type = "font";
              key = row "red" "Interface";
            }
            (boxBottom "red")

            # Uptime
            (boxTop "magenta" "Uptime" 49)
            {
              type = "uptime";
              key = row "magenta" "Uptime";
            }
            {
              type = "disk";
              keyIcon = cakeIcon;
              key = row "magenta" "OS Age";
              folders = "/";
              format = "{create-time:10} [{days} days]";
            }
            (boxBottom "magenta")

            # Bottom border of the whole layout
            {
              type = "custom";
              key = "╚═════════════════{$5}╝";
              format = "";
            }

            "break"
          ];
        };
      };
    };
}
