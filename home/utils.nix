{ pkgs, ... }:

{
  home.packages = with pkgs; [
    discord

    # Window manager satellite
    xwayland-satellite

    # Text editor
    featherpad

    # Word Document
    libreoffice
    qalculate-qt

    # VNC viewer
    tigervnc
    xorg-server
    xinit
  ];
}
