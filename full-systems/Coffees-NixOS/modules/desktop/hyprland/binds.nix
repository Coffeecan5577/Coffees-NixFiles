{
  flake.modules.homeManager.desktop-hyprland = {lib, ...}: let
    lua = lib.generators.mkLuaInline;
    # Key combo using the `mainMod` Lua local, e.g. (mod "SHIFT + Return")
    mod = keys: lua ''mainMod .. " + ${keys}"'';
    # Build one hl.bind(keys, hl.dsp.<dispatcher>, flags?) call
    bind = keys: dispatcher: {_args = [keys (lua "hl.dsp.${dispatcher}")];};
    bindFlags = keys: dispatcher: flags: {_args = [keys (lua "hl.dsp.${dispatcher}") flags];};
    exec = cmd: ''exec_cmd(${builtins.toJSON cmd})'';

    workspaces = lib.range 1 10;
    key = n: toString (lib.mod n 10); # workspace 10 -> key 0
  in {
    wayland.windowManager.hyprland.settings.bind =
      [
        (bind (mod "SHIFT + Return") "exec_cmd(terminal)")
        (bind (mod "SHIFT + C") "window.close()")
        (bind (mod "SHIFT + Q") "exit()")
        (bind (mod "R") "exec_cmd(fileManager)")
        (bind (mod "SHIFT + W") "exec_cmd(browser)")
        (bind (mod "F") "window.float()")
        (bind (mod "D") ''exec_cmd(menu .. " --show drun")'')
        (bind (mod "P") "window.pin()")
        (bind (mod "V") ''exec_cmd("cliphist list | " .. menu .. " --dmenu | cliphist decode | wl-copy")'')
        (bind (mod "B") (exec "pkill -SIGUSR2 waybar"))
        (bind (mod "SHIFT + B") (exec "pkill -SIGUSR1 waybar"))
        (bind (mod "L") (exec "loginctl lock-session"))
        (bind (mod "P") (exec "hyprpicker -an"))
        (bind (mod "N") (exec "swaync-client -t"))
        # (bind "Print" (exec "grimblast --notify --freeze copysave area"))
        (bind (mod "SHIFT + Print") (exec "flameshot screen --path ~/Pictures/Screenshots"))

        # Moving focus
        (bind (mod "left") ''focus({ direction = "left" })'')
        (bind (mod "right") ''focus({ direction = "right" })'')
        (bind (mod "up") ''focus({ direction = "up" })'')
        (bind (mod "down") ''focus({ direction = "down" })'')
        # Moving windows
        (bind (mod "SHIFT + left") ''window.swap({ direction = "left" })'')
        (bind (mod "SHIFT + right") ''window.swap({ direction = "right" })'')
        (bind (mod "SHIFT + up") ''window.swap({ direction = "up" })'')
        (bind (mod "SHIFT + down") ''window.swap({ direction = "down" })'')
        # Resizing windows
        (bind (mod "CTRL + left") "window.resize({ x = -60, y = 0, relative = true })")
        (bind (mod "CTRL + right") "window.resize({ x = 60, y = 0, relative = true })")
        (bind (mod "CTRL + up") "window.resize({ x = 0, y = -60, relative = true })")
        (bind (mod "CTRL + down") "window.resize({ x = 0, y = 60, relative = true })")

        # Switch to previous/next workspace
        (bind (mod "ALT + left") ''focus({ workspace = "e-1" })'')
        (bind (mod "ALT + right") ''focus({ workspace = "e+1" })'')
        # Send active window to previous/next workspace (and follow it)
        (bind (mod "ALT + SHIFT + left") ''window.move({ workspace = "-1" })'')
        (bind (mod "ALT + SHIFT + right") ''window.move({ workspace = "+1" })'')

        # Scratchpad
        (bind (mod "S") ''workspace.toggle_special("magic")'')
        (bind (mod "SHIFT + S") ''window.move({ workspace = "special:magic" })'')

        # Move/resize windows with mainMod + LMB/RMB and dragging
        (bindFlags (mod "mouse:272") "window.drag()" {mouse = true;})
        (bindFlags (mod "mouse:273") "window.resize()" {mouse = true;})
      ]
      # Switching workspaces / moving windows to workspaces (silently)
      ++ map (n: bind (mod (key n)) "focus({ workspace = ${toString n} })") workspaces
      ++ map (n: bind (mod "SHIFT + ${key n}") "window.move({ workspace = ${toString n}, follow = false })") workspaces
      # Laptop multimedia keys for volume and LCD brightness
      ++ map (b:
        bindFlags (lib.head b) (exec (lib.last b)) {
          locked = true;
          repeating = true;
        }) [
        ["XF86AudioRaiseVolume" "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"]
        ["XF86AudioLowerVolume" "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"]
        ["XF86AudioMute" "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"]
        ["XF86AudioMicMute" "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"]
        [(mod "bracketright") "brightnessctl s 10%+"]
        [(mod "bracketleft") "brightnessctl s 10%-"]
      ]
      # Audio playback
      ++ map (b: bindFlags (lib.head b) (exec (lib.last b)) {locked = true;}) [
        ["XF86AudioNext" "playerctl next"]
        ["XF86AudioPause" "playerctl play-pause"]
        ["XF86AudioPlay" "playerctl play-pause"]
        ["XF86AudioPrev" "playerctl previous"]
      ];
  };
}
