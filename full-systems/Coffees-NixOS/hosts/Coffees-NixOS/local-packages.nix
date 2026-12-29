{
  pkgs,
  inputs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    inputs.zen-browser.packages.${stdenv.hostPlatform.system}.twilight
    inputs.claude-desktop.packages.${pkgs.system}.default
  ];
}
