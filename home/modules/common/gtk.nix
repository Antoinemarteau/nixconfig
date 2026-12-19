{ pkgs, config, ... }:
{
    home.pointerCursor = {
        enable = true;
        name = "Numix-Cursor-Light";
        package = pkgs.numix-cursor-theme;
    };

    gtk = {
        enable = true;

        font.name = "DejaVu Sans 11";

        theme = {
            name = "Matcha-dark-aliz";
            package = pkgs.matcha-gtk-theme;
        };

        iconTheme = {
            name = "Papirus-Dark";
            package = pkgs.papirus-icon-theme;
        };

        gtk2.configLocation = "${config.xdg.configHome}/gtk-2.0/gtkrc";
        gtk4.theme = null; # silent warning since 26.04
    };
}
