{ pkgs, username, ... }:

{
  # Required for user-specific system.defaults
  system.primaryUser = username;

  # Let Determinate manage Nix (not nix-darwin)
  nix.enable = false;

  # Determinate owns /etc/nix/nix.conf and includes this custom file.
  # Keep cache trust here so flake nixConfig does not get ignored for admin users.
  system.activationScripts.determinateNixCustomConfig.text = ''
    install -d -m 0755 /etc/nix
    install -m 0644 ${pkgs.writeText "nix.custom.conf" ''
      # Managed by nix-darwin via ~/.dotfiles/nix/darwin.nix.
      trusted-users = root @admin
      extra-substituters = https://cache.numtide.com
      extra-trusted-substituters = https://cache.numtide.com
      extra-trusted-public-keys = niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=
    ''} /etc/nix/nix.custom.conf
  '';

  # macOS System Settings
  system.defaults = {
    # Dock
    dock = {
      autohide = true;
      launchanim = true; # Bounce animation when opening apps
      show-recents = false;
      tilesize = 48;
      orientation = "bottom";
      show-process-indicators = true;
      wvous-tl-corner = 1;  # Top-left: disabled
      wvous-tr-corner = 2;  # Top-right: Mission Control
      wvous-bl-corner = 1; # Bottom-left: Lock Screen
      wvous-br-corner = 1;  # Bottom-right: disabled
    };

    # Finder
    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      ShowPathbar = false;
      FXEnableExtensionChangeWarning = false;
      _FXShowPosixPathInTitle = true;
    };

    # Global
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      ApplePressAndHoldEnabled = false;
      AppleShowAllExtensions = true;
      InitialKeyRepeat = 10;
      KeyRepeat = 1;
      "com.apple.trackpad.scaling" = 3.0;
    };

    # Trackpad
    trackpad = {
      Clicking = true; # Tap to click
      FirstClickThreshold = 0; # Click pressure (0 = light, 1 = medium, 2 = firm)
    };

    # Loginwindow
    loginwindow = {
      GuestEnabled = false;
    };

    # Require password immediately after sleep
    screensaver = {
      askForPassword = true;
      askForPasswordDelay = 0;
    };

    # No widgets on desktop
    WindowManager.StandardHideWidgets = true;

    # Google Chrome: keep the bookmarks bar visible (bookmarks stay user-editable).
    CustomUserPreferences."com.google.Chrome" = {
      BookmarkBarEnabled = true;
    };
  };

  # Sleep settings
  power.sleep.computer = 10;  # Minutes until computer sleeps
  power.sleep.display = 3;    # Minutes until display sleeps

  # Keyboard remaps via macOS hidutil (Caps Lock -> Esc)
  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToEscape = true;
  };

  # Hotkey daemon for app launchers and Chrome shortcuts.
  # No skhdConfig: skhd reads ~/.config/skhd/skhdrc (linked from skhd/skhdrc in home.nix).
  services.skhd.enable = true;

  # Allow Touch ID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  # Fonts (system-wide so all apps like Cursor/Ghostty can find them)
  fonts.packages = with pkgs; [
    nerd-fonts.d2coding
  ];

  # Homebrew (only for apps not available in nixpkgs)
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "zap";
      autoUpdate = true;
      upgrade = true;
    };

    taps = [
      "databricks/tap"
    ];

    brews = [
      "openssl@3"
      "databricks/tap/databricks"
      "bazelisk" # also provides `bazel`; Langdock repo + Cursor's Bazel extension
    ];

    casks = [
      "1password"
      "beekeeper-studio"
      "docker-desktop"
      "ghostty"
      "google-chrome"
      "langdock"
      "linear"
      "slack"
      "spotify"
      # "teleport-suite" installed manually from cdn.teleport.dev (18.11.13) because Homebrew only ships 19 and teleport.langdock.dev is on 18. Re-add once the cluster is on 19.
      "chatgpt"
    ];
  };

  # Required for nix-darwin
  system.stateVersion = 5;
}
