{ pkgs, ... }:
{
  home.username = "shamilton";
  home.homeDirectory = "/home/shamilton";

  # Binary cache (nix.elliottmgmt.com) is configured in install.sh
  # via ~/.config/nix/nix.conf because standalone home-manager
  # cannot configure the Nix daemon directly.

  # Coder-specific packages (if any) go here.
  home.packages = with pkgs; [
  ];
}
