{ pkgs, ... }:
{
  home.stateVersion = "24.05";

  home.packages = with pkgs; [
    btop
    direnv
    fastfetch
    fzf
    neovim
    ripgrep
    starship
    zellij
  ];
}
