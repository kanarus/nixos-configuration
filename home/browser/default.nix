{ pkgs, config, ... }:
{
  home.packages = [
    # pkgs.google-chrome
  ];

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      "BlockAboutAddons" = true;   # block about:addons   (GUI addons manager)
      "BlockAboutConfig" = true;   # block about:config   (GUI config manager)
      "BlockAboutProfiles" = true; # block about:profiles (GUI profiles manager)
      "FirefoxHome" = {
        "Search" = false;
        "TopSites" = false;
        "SponsoredTopSites" = false;
        "Highlights" = false;
        "Pocket" = false;
        "SponsoredPocket" = false;
        "Stories" = false;
        "SponsoredStories" = false;
        "Snippets" = false;
        "Locked" = true;
      };
      "DisableProfileImport" = true;
      "NoDefaultBookmarks" = true;
      "DisplayBookmarksToolbar" = "newtab";
      "ManagedBookmarks" = [
        {
          "toplevel_name" = "Bookmarks";
        }
        {
          "name" = "京大ポータル";
          "url" = "https://student.iimc.kyoto-u.ac.jp";
        }
      ];
      "PopupBlocking" = {
        "Default" = false;
        "Locked" = true;
        "Allow" = [
          "https://lms.gakusei.kyoto-u.ac.jp/"
        ];
      };
      "ExtensionSettings" = {
        "*" = {
          "installation_mode" = "blocked"; # block any other addons not listed below
          # "installation_mode" = "allowed";
        };
        "uBlock0@raymondhill.net" = {
          "installation_mode" = "force_installed";
          "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        };
        "forbid-google-ai-followup@kanarus.dev" = {
          "installation_mode" = "force_installed";
          "install_url" = "https://addons.mozilla.org/firefox/downloads/latest/forbid-google-ai-followup/latest.xpi";
        };
      };
    };
    profiles."kanarus" = {
      settings = {
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "browser.tabs.groups.enabled" = true;
        # "browser.translations.automaticallyPopup" = false;
        "toolkit.scrollbox.verticalScrollDistance" = 5;
        "general.smoothscroll.lines.durationMaxMs" = 600;
        "general.smoothscroll.lines.durationMinMs" = 400;
        "general.smoothscroll.pages.durationMaxMs" = 500;
        "general.smoothscroll.currentVelocityWeighting" = 0;
      };
    };
  };
}
