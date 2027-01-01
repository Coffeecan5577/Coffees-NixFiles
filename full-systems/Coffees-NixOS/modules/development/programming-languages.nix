{
  flake.modules.nixos.development-programming-languages = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      go
      # python314
      uv
      lua
      nixd
    ];
  };
}
