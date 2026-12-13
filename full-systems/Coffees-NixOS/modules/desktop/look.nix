{
  flake.modules.homeManager.desktop-look = {inputs, ...}: {
    imports = [inputs.look.homeModules.default];

    programs.lookapp = {
      enable = true;
      theme = "liquid";
      settings = {
        bar_slot = "running";
        file_scan_extra_roots = ["~/Coffees-NixFiles/full-systems/Coffees-NixOS"];
        ai_enabled = true;
      };
    };
  };
}
