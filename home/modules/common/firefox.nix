{ pkgs, config, ... }:
{
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    languagePacks = [ "fr" "en-US" ];
    package = pkgs.firefox;

    profiles.default = {
      isDefault = true;
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      };
      userChrome =
      ''
        /* menu and toolbars font size */
        #navigator-toolbox {
            font-size: 14pt !important;
        }

        /* global font size*/
        * {
            font-size: 12pt !important;
        }
      '';
    };
  };
}
