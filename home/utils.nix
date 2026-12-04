{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Window manager satellite
    xwayland-satellite

    # Text editor
    featherpad

    # Word Document
    libreoffice
    qalculate-qt
  ];
}
