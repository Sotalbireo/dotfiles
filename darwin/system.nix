{
  lib,
  userName,
  ...
}:
{
  security.pam.services.sudo_local.touchIdAuth = true; # Enable Touch ID for sudo

  # 電源設定のうち、バッテリー駆動と電源接続で値が同じ項目
  power.sleep.harddisk = 10; # disksleep: 10分
  power.sleep.allowSleepByPowerButton = true; # Sleep On Power Button

  system = {
    activationScripts.postActivation.text = lib.mkAfter ''
      # macOS の設定変更をログアウトなしで即時反映する
      /usr/bin/sudo -u ${userName} /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

      # 電源設定: バッテリー駆動(-b)と電源接続(-c)で値が異なる項目は pmset で個別に指定する
      # (power.sleep.* は両者を区別できないため使わない)
      # lowpowermode / lessbright は手動で切り替える設定なので固定しない
      /usr/bin/pmset -b sleep 1 displaysleep 3 womp 0
      /usr/bin/pmset -c sleep 0 displaysleep 60 womp 1
    '';

    defaults = {
      dock = {
        autohide = true;
        mineffect = "scale";
        mru-spaces = false;
        tilesize = 46;
        launchanim = true;
        show-process-indicators = true;
        show-recents = false;
        showAppExposeGestureEnabled = false;
        showDesktopGestureEnabled = true;
        showLaunchpadGestureEnabled = true;
        showMissionControlGestureEnabled = true;
        wvous-br-corner = 1;
      };

      finder = {
        AppleShowAllExtensions = true;
        AppleShowAllFiles = true;
        FXDefaultSearchScope = "SCcf";
        FXEnableExtensionChangeWarning = false;
        FXPreferredViewStyle = "Nlsv";
        FXRemoveOldTrashItems = true;
        NewWindowTarget = "Home";
        QuitMenuItem = true;
        ShowExternalHardDrivesOnDesktop = true;
        ShowHardDrivesOnDesktop = true;
        ShowMountedServersOnDesktop = true;
        ShowPathbar = true;
        ShowRemovableMediaOnDesktop = true;
        ShowStatusBar = true;
        _FXShowPosixPathInTitle = false; # show full POSIX path in title bar
        _FXSortFoldersFirst = false;
        _FXSortFoldersFirstOnDesktop = true;
      };

      iCal = {
        "first day of week" = "Monday";
      };

      menuExtraClock = {
        Show24Hour = true;
        ShowDate = 0;
        ShowDayOfWeek = true;
      };

      screencapture.show-thumbnail = false;

      trackpad = {
        ActuateDetents = true;
        ActuationStrength = 0; # 0: enable silent click
        Clicking = true;
        Dragging = false;
        ForceSuppressed = true; # 「調べる＆データ検出」を「1本指で強めのクリック」にしない
        TrackpadCornerSecondaryClick = 0;
        TrackpadFourFingerHorizSwipeGesture = 2;
        TrackpadFourFingerPinchGesture = 2;
        TrackpadFourFingerVertSwipeGesture = 2;
        TrackpadMomentumScroll = true;
        TrackpadPinch = true;
        TrackpadRightClick = true;
        TrackpadRotate = true;
        TrackpadThreeFingerDrag = false;
        TrackpadThreeFingerHorizSwipeGesture = 0;
        TrackpadThreeFingerTapGesture = 2;
        TrackpadThreeFingerVertSwipeGesture = 0;
        TrackpadTwoFingerDoubleTapGesture = true;
      };

      universalaccess = {
        reduceMotion = true;
      };

      NSGlobalDomain = {
        AppleEnableSwipeNavigateWithScrolls = false;
        AppleInterfaceStyleSwitchesAutomatically = true;
        NSTableViewDefaultSizeMode = 2;
        AppleKeyboardUIMode = 3; # enable full keyboard access for all controls (e.g. enable Tab in modal dialogs)
        ApplePressAndHoldEnabled = true;
        AppleShowAllExtensions = true;
        "com.apple.sound.beep.feedback" = 1;
        "com.apple.swipescrolldirection" = false;
        "com.apple.trackpad.forceClick" = false;
        "com.apple.trackpad.scaling" = 0.6875;

        # キーリピート開始までの待ち時間: 15(225ms) ~ 120(1800ms)
        InitialKeyRepeat = 15;
        # キーリピート速度（小さいほど速い）: 2(30ms) ~ 120(1800ms)
        KeyRepeat = 2;

        # 入力補助の自動置換系を無効化
        NSAutomaticCapitalizationEnabled = false;
        NSAutomaticDashSubstitutionEnabled = false;
        NSAutomaticPeriodSubstitutionEnabled = false;
        NSAutomaticQuoteSubstitutionEnabled = false;
        NSAutomaticSpellingCorrectionEnabled = false;
      };

      CustomUserPreferences = {
        "com.apple.AppleMultitouchTrackpad" = {
          TrackpadScroll = 1;
        };
        "com.apple.symbolichotkeys" = {
          AppleSymbolicHotKeys = {
            # Spotlight検索を無効化
            "64" = {
              enabled = false;
            };
            # Finder 検索ウィンドウを無効化
            "65" = {
              enabled = false;
            };
          };
        };
        ".GlobalPreferences" = {
          # automatically switch to a new space when switching to the application
          AppleSpacesSwitchOnActivate = true;
        };
        "com.apple.finder" = {
          AppleShowAllFiles = true;
          ShowExternalHardDrivesOnDesktop = false;
          ShowHardDrivesOnDesktop = false;
          ShowMountedServersOnDesktop = false;
          ShowRemovableMediaOnDesktop = false;
          _FXSortFoldersFirst = false;
        };
        "com.apple.desktopservices" = {
          # Avoid creating .DS_Store files on network or USB volumes
          DSDontWriteNetworkStores = true;
          DSDontWriteUSBStores = true;
        };
        "com.apple.screencapture" = {
          location = "~/Pictures/ss";
          type = "png";
        };
        "com.apple.AdLib" = {
          allowApplePersonalizedAdvertising = false;
        };

        loginwindow = {
          GuestEnabled = false;
          SHOWFULLNAME = false;
        };
      };

      WindowManager = {
        EnableStandardClickToShowDesktop = false;
        GloballyEnabled = false; # Stage manager
      };
    };

    startup.chime = false;
  };

  time.timeZone = "Asia/Tokyo";
}
