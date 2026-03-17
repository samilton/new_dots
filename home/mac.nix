{ pkgs, ... }:
{
  home.username = "sam";
  home.homeDirectory = "/Users/sam";

  home.packages = with pkgs; [
    _1password
  ];
}
