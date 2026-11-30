{ pkgs, ... }:
{
  # see https://wiki.nixos.org/wiki/Firefox

  programs.firefox = {
    enable = true;

    policies = {
      DisablePocket = true;
      DisableTelemetry = true;
      OfferToSaveLogins = false;
      #      Bookmarks = [
      #        { Title = "github"; URL = "https://github.com"; Placement = "toolbar"; Folder = "common"; }
      #      ];
      ExtensionSettings =
        let
          moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
        in
        {
          "uBlock0@raymondhill.net" = {
            install_url = moz "ublock-origin";
            installation_mode = "force_installed";
            updates_disabled = true;
          };
          "{d9a16cee-f53a-40ba-9f25-f8a76a91b4fb}" = {
            install_url = moz "add-to-pinry";
            installation_mode = "force_installed";
          };
        };
      "3rdparty".Extensions = {
        "uBlock0@raymondhill.net".adminSettings = {
          userSettings = {
            uiTheme = "dark";
          };
          userFilters = ''
            google.com##.hdzaWe
            youtube.com##ytd-reel-shelf-renderer
            youtube.com##ytd-rich-shelf-renderer[is-shorts]
            youtube.com##grid-shelf-view-model:has(ytm-shorts-lockup-view-model)
            youtube.com##ytd-rich-item-renderer:has(a[href^="/shorts/"])
            youtube.com##ytd-video-renderer:has(a[href^="/shorts/"])
            youtube.com##ytd-grid-video-renderer:has(a[href^="/shorts/"])
            youtube.com##ytd-guide-entry-renderer:has(a[title="Shorts"])
            youtube.com##ytd-mini-guide-entry-renderer:has(a[title="Shorts"])
            youtube.com##yt-tab-shape[tab-title="Shorts"]
            ||youtube.com/shorts/$document
          ''; # blocks google ai overview in search results
        };
      };
    };

    profiles.default = {
      isDefault = true;
      containersForce = true;
      containers = {
        "1-personal" = {
          id = 1;
          color = "purple";
          icon = "fingerprint";
        };
        "2-arini" = {
          id = 2;
          color = "orange";
          icon = "briefcase";
        };
        "3-ocf" = {
          id = 3;
          color = "blue";
          icon = "chill";
        };
        "4-mb2" = {
          id = 4;
          color = "red";
          icon = "dollar";
        };
        "5-pp" = {
          id = 5;
          color = "red";
          icon = "dollar";
        };
      };
      bookmarks = {
        force = true;
        settings = [
          {
            name = "chat.jaysa.net";
            keyword = "c";
            url = "https://chat.jaysa.net";
          }
          {
            name = "rss.jaysa.net";
            keyword = "r";
            url = "https://rss.jaysa.net";
          }
          {
            name = "Slack";
            keyword = "sl";
            url = "https://app.slack.com/client";
          }
          {
            name = "Microsoft Teams";
            keyword = "teams";
            url = "https://teams.cloud.microsoft";
          }
          {
            name = "Discord";
            keyword = "d";
            url = "https://discord.com/channels/";
          }
          {
            name = "google calendar";
            keyword = "cal";
            url = "https://calendar.google.com/calendar/u/0/r/week";
          }
          {
            name = "arini3 repo";
            keyword = "arini3";
            url = "https://github.com/arini-ai/arini3";
          }
          {
            name = "arini3 PRs";
            keyword = "prs";
            url = "https://github.com/arini-ai/arini3/pulls";
          }
          {
            name = "my own arini3 PRs";
            keyword = "myprs";
            url = "https://github.com/arini-ai/arini3/pulls/@me";
          }
          {
            name = "planetscale";
            keyword = "pscale";
            url = "https://app.planetscale.com/arini";
          }
          {
            name = "claude";
            keyword = "cl";
            url = "https://claude.ai/";
          }
          {
            name = "Google Drive";
            keyword = "gd";
            url = "https://workspace.google.com/";
          }
          {
            name = "Zoho Mail";
            keyword = "zm";
            url = "https://mail.zoho.com/zm/#mail/folder/inbox";
          }
          {
            name = "Google Maps";
            keyword = "maps";
            url = "https://www.google.com/maps";
          }
          {
            name = "Gmail";
            keyword = "gm";
            url = "https://mail.google.com/mail/u/0/#inbox";
          }
          {
            name = "Outlook"; # for arini
            keyword = "ol";
            url = "https://outlook.cloud.microsoft/mail";
          }
          {
            name = "bill.com"; # for arini
            keyword = "bill";
            url = "https://app01.us.bill.com";
          }
          {
            name = "goblin";
            keyword = "goblin";
            url = "https://linear.app/arini/project/goblin-851d7a4f0829/issues?filter=eyJhbmQiOlt7InN0YXRlIjp7Im5hbWUiOnsibmluIjpbIkNhbmNlbGVkIiwiRHVwbGljYXRlIiwiRG9uZSJdfX19XX0";
          }
        ];
      };
      search = {
        force = true;
        default = "google";
        privateDefault = "ddg";
        engines = {
          "Wiktionary" = {
            urls = [
              {
                template = "https://en.wiktionary.org/w/index.php?search={searchTerms}&title=Special:Search&go=Go";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "def" ];
          };
          "Youtube Music" = {
            urls = [
              {
                template = "https://music.youtube.com/search?q={searchTerms}";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "ytm" ];
          };
          "Youtube" = {
            urls = [
              {
                template = "https://www.youtube.com/results?search_query={searchTerms}";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            definedAliases = [ "yt" ];
          };
          "Nix Packages" = {
            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "channel";
                    value = "unstable";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "np" ];
          };
        };
      };
      extensions = {
        settings."@testpilot-containers" = {
          force = true;
          settings = {
            "siteContainerMap@@_discord.com" = {
              userContextId = "1";
              neverAsk = true;
            };
            "siteContainerMap@@_app.slack.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_github.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_calendar.google.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_drive.google.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_app.infisical.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_spaceship.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_planetscale.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_app.notion.com" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_claude.ai" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_linear.app" = {
              userContextId = "2";
              neverAsk = true;
            };
            "siteContainerMap@@_bill.com" = {
              userContextId = "4";
              neverAsk = true;
            };
          };
        };
        packages = with pkgs.nur.repos.rycee.firefox-addons; [
          bitwarden
          darkreader
          onepassword-password-manager # for work...
          multi-account-containers
          easy-container-shortcuts # ctrl + shift + 1...9 for my container shortcuts. and others lol
          gruvbox-dark-theme
        ];
      };
      settings = {
        #"extensions.activeThemeID" = "{dd525cca-875b-4072-97e6-a7758c3f8397}"; #melange color scheme (needs tweaking)
        "extensions.activeThemeID" = "{eb8c4a94-e603-49ef-8e81-73d3c4cc04ff}"; # gruvbox dark
        "extensions.autoDisableScopes" = 0; # prevent firefox from auto-disable extensions when first opening
        "browser.startup.homepage" = "https://jaysa.net";
        "privacy.resistFingerprinting" = false;
        "browser.newtabpage.enabled" = false; # blank nettw tab page
        #"layout.css.prefers-color-scheme.content-override" = 0;
        #"ui.systemUsesDarkTheme" = 1; #i can prob set some GTK var to get the same thing but like whatever. firefox own ui pages must be dark
        "browser.uiCustomization.state" = builtins.toJSON {
          placements = {
            widget-overflow-fixed-list = [ ];
            unified-extensions-area = [
              "_testpilot-containers-browser-action" # Multi-Account Containers
              "addon_darkreader_org-browser-action" # Dark Reader
              "firefox_container-shortcuts_strategery_io-browser-action"
            ];
            nav-bar = [
              "back-button"
              "forward-button"
              "stop-reload-button"
              "home-button"
              "customizableui-special-spring1"
              "vertical-spacer"
              "urlbar-container"
              "customizableui-special-spring2"
              "reset-pbm-toolbar-button"
              "_d634138d-c276-4fc8-924b-40a0ea21d284_-browser-action" # 1Password
              "_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action" # Bitwarden
              "ublock0_raymondhill_net-browser-action"
              "unified-extensions-button"
              "downloads-button"
            ];
            toolbar-menubar = [ "menubar-items" ];
            TabsToolbar = [
              "tabbrowser-tabs"
              "new-tab-button"
              "alltabs-button"
              "ai-window-toggle"
            ];
            vertical-tabs = [ ];
            PersonalToolbar = [
              "personal-bookmarks"
            ];
          };
          seen = [
            "reset-pbm-toolbar-button"
            "addon_darkreader_org-browser-action"
            "_d634138d-c276-4fc8-924b-40a0ea21d284_-browser-action"
            "_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action"
            "ai-window-toggle"
            "developer-button"
            "ublock0_raymondhill_net-browser-action"
            "screenshot-button"
            "firefox_container-shortcuts_strategery_io-browser-action"
            "_testpilot-containers-browser-action"
          ];
          dirtyAreaCache = [
            "unified-extensions-area"
            "nav-bar"
            "vertical-tabs"
            "PersonalToolbar"
            "toolbar-menubar"
            "TabsToolbar"
          ];
          currentVersion = 25;
          newElementCount = 6;
        };
      };
    };
  };
}
