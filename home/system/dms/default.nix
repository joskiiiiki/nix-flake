{
  config,
  lib,
  inputs,
  ...
}:
let
  blur = config.var.theme.blur;

  transparency = if blur then config.var.theme.system-opacity else 1.0;
  border-size = config.var.theme.border-size;
  rounding = config.var.theme.rounding;

in
{
  imports = [ inputs.dms.homeModules.dank-material-shell ];

  stylix.targets.dank-material-shell.enable = false;

  programs.dank-material-shell = {
    enable = true;

    settings = {
      lockScreenWidgetInstances = [
        {
          id = "lock_clock";
          widgetType = "desktopClock";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            style = "expressive";
            transparency = 0;
            weight = 0;
            twoTone = true;
            showDate = false;
            showDigitalSeconds = false;
            showAnalogNumbers = false;
            showAnalogSeconds = true;
            autoPosition = true;
            colorMode = "default";
            customColor = "#ffffff";
          };
        }
        {
          id = "lock_date";
          widgetType = "lockDate";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            format = "short";
            colorMode = "default";
            customColor = "#ffffff";
          };
        }
        {
          id = "lock_auth";
          widgetType = "lockAuth";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            style = "expressive";
            profileVisibility = "always";
            passwordVisibility = "always";
          };
        }
        {
          id = "lock_notifications";
          widgetType = "lockNotifications";
          enabled = false;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            mode = 2;
          };
        }
        {
          id = "lock_status";
          widgetType = "lockStatus";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            showMediaPlayer = true;
            showWeather = true;
            background = false;
          };
        }
        {
          id = "lock_power";
          widgetType = "lockPower";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            shape = "round";
          };
        }
      ];
      greeterWidgetInstances = [
        {
          id = "lock_clock";
          widgetType = "desktopClock";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            style = "expressive";
            transparency = 0;
            weight = 0;
            twoTone = true;
            showDate = false;
            showDigitalSeconds = false;
            showAnalogNumbers = false;
            showAnalogSeconds = true;
            autoPosition = true;
            colorMode = "default";
            customColor = "#ffffff";
          };
        }
        {
          id = "lock_date";
          widgetType = "lockDate";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            format = "short";
            colorMode = "default";
            customColor = "#ffffff";
          };
        }
        {
          id = "lock_auth";
          widgetType = "lockAuth";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            style = "expressive";
            profileVisibility = "always";
            passwordVisibility = "always";
          };
        }
        {
          id = "lock_status";
          widgetType = "lockStatus";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            showMediaPlayer = true;
            showWeather = true;
            background = false;
          };
        }
        {
          id = "lock_power";
          widgetType = "lockPower";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
            shape = "round";
          };
        }
        {
          id = "greeter_session";
          widgetType = "greeterSession";
          enabled = true;
          config = {
            displayPreferences = [
              "all"
            ];
            syncPositionAcrossScreens = true;
          };
        }
      ];
      displayNameMode = "system";
      currentThemeName = "custom";
      customThemeFile = "${config.xdg.configHome}/dms/system.json";
      registryThemeVariants = { };
      radiusStrength = 38;
      clockFormat = "24h";
      showSeconds = false;
      padHours12Hour = false;
      useFahrenheit = false;
      motionDuration = -1;
      enableRippleEffects = true;
      blurBorderEnabled = true;
      blurBorderColor = "outline";
      blurBorderCustomColor = "#ffffff";
      blurBorderOpacity = 0.5;
      wallpaperFillMode = "Fill";
      lockDateFormat = "";
      useAutoLocation = false;
      weatherEnabled = true;
      fontFamily = "JetBrains Mono Nerd Font";
      monoFontFamily = "JetBrains Mono Nerd Font";
      fontWeight = 400;
      fontScale = 1;
      lockScreenShowPowerActions = true;
      lockScreenShowProfileImage = true;
      powerActionConfirm = true;
      powerActionHoldDuration = 0.5;
      powerMenuActions = [
        "reboot"
        "logout"
        "poweroff"
        "lock"
        "suspend"
        "restart"
      ];
      powerMenuDefaultAction = "logout";
      powerMenuGridLayout = false;
      dockConfigs = [
        {
          id = "dock";
          name = "Dock";
          enabled = true;
          screenPreferences = [
            "all"
          ];
          showOnLastDisplay = true;
          position = 1;
          mode = "compact";
          middleClickAction = "close";
          taskbarAlign = "center";
          widgetExpansion = "popout";
          iconSize = 40;
          spacing = 10;
          itemSpacing = 4;
          margin = 5;
          notch = false;
          bottomGap = 0;
          transparency = transparency;
          followInterfaceStyle = true;
          autoHide = false;
          smartAutoHide = true;
          useOverlayLayer = false;
          editOnRightClick = false;
          showEditWidgetsInContextMenu = true;
          showOnFullscreen = false;
          openOnOverview = true;
          groupByApp = true;
          separatePinnedAndRunningApps = true;
          showRunningApps = true;
          restoreSpecialWorkspaceOnClick = false;
          isolateDisplays = false;
          indicatorStyle = "line";
          borderEnabled = true;
          borderColor = "surfaceText";
          borderOpacity = 0.15;
          borderThickness = border-size;
          launcherEnabled = true;
          launcherLogoMode = "os";
          launcherLogoCustomPath = "";
          launcherLogoColorOverride = "";
          launcherLogoSizeOffset = 0;
          launcherLogoBrightness = 0.5;
          launcherLogoContrast = 1;
          maxVisibleApps = 0;
          maxVisibleRunningApps = 0;
          showOverflowBadge = true;
          showTrash = false;
          trashFileManager = "default";
          trashCustomCommand = "";
          magnification = false;
          magnificationScale = 130;
          magnificationProfile = "parabolic";
          magnificationExpand = false;
          order = [ ];
          widgets = [
            {
              id = "dock_launcher";
              widgetId = "dockLauncher";
              enabled = true;
            }
            {
              id = "dock_apps";
              widgetId = "appsDock";
              enabled = true;
            }
            {
              id = "dock_trash";
              widgetId = "dockTrash";
              enabled = true;
            }
          ];
        }
      ];
      currentThemeCategory = "custom";
      matugenScheme = "scheme-tonal-spot";
      runUserMatugenTemplates = true;
      matugenTargetMonitor = "";
      popupTransparency = transparency;
      dmsWindowsFloatingSeeded = [
        "niri"
      ];
      widgetBackgroundColor = "sth";
      widgetColorMode = "default";
      controlCenterTileColorMode = "primary";
      buttonColorMode = "primary";
      niriLayoutGapsOverride = -1;
      niriLayoutRadiusOverride = -1;
      niriLayoutBorderSize = -1;
      hyprlandLayoutGapsOverride = -1;
      hyprlandLayoutRadiusOverride = -1;
      hyprlandLayoutBorderSize = -1;
      mangoLayoutGapsOverride = -1;
      mangoLayoutRadiusOverride = -1;
      mangoLayoutBorderSize = -1;
      windSpeedUnit = "kmh";
      blurEnabled = blur;
      blurBorderSeeded = true;
      blurForegroundLayers = true;
      blurLayerOutlineOpacity = 0.12;
      blurredWallpaperLayer = false;
      blurWallpaperOnOverview = false;
      controlCenterColumns = 8;
      controlCenterWidgets = [
        {
          id = "user";
          enabled = true;
          w = 5;
          h = 1;
        }
        {
          id = "settings";
          enabled = true;
          w = 1;
          h = 1;
          small = true;
        }
        {
          id = "lock";
          enabled = true;
          w = 1;
          h = 1;
          small = true;
        }
        {
          id = "power";
          enabled = true;
          w = 1;
          h = 1;
          small = true;
        }
        {
          enabled = true;
          id = "volumeSlider";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "brightnessSlider";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "wifi";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "bluetooth";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "audioOutput";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "audioInput";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "nightMode";
          w = 4;
          h = 1;
        }
        {
          enabled = true;
          id = "darkMode";
          w = 4;
          h = 1;
        }
        {
          id = "edit";
          enabled = true;
          w = 1;
          h = 1;
          small = true;
        }
        {
          id = "runningApps";
          enabled = true;
          w = 4;
          h = 1;
          small = true;
          col = 0;
          row = 6;
        }
      ];
      workspaceNameIcons = { };
      scrollTitleEnabled = true;
      audioVisualizerEnabled = false;
      audioWheelScrollAmount = 5;
      appIdSubstitutions = [
        {
          pattern = "Spotify";
          replacement = "spotify";
          type = "exact";
        }
        {
          pattern = "beepertexts";
          replacement = "beeper";
          type = "exact";
        }
        {
          pattern = "home assistant desktop";
          replacement = "homeassistant-desktop";
          type = "exact";
        }
        {
          pattern = "com.transmissionbt.transmission";
          replacement = "transmission-gtk";
          type = "contains";
        }
        {
          pattern = "^steam_app_(\\d+)$";
          replacement = "steam_icon_$1";
          type = "regex";
        }
      ];
      centeringMode = "index";
      clockDateFormat = "";
      browserPickerViewMode = "grid";
      appPickerViewMode = "grid";
      sortAppsAlphabetically = false;
      appLauncherGridColumns = 5;
      appLauncherIconColumns = 5;
      spotlightSectionViewModes = {
        apps = "list";
      };
      appDrawerSectionViewModes = { };
      niriOverviewOverlayEnabled = true;
      niriOverviewLauncherStyle = "full";
      dankLauncherV2Size = "micro";
      dankLauncherV2BorderEnabled = false;
      dankLauncherV2BorderThickness = border-size;
      dankLauncherV2BorderColor = "surfaceText";
      dankLauncherV2ShowFooter = true;
      dankLauncherV2UnloadOnClose = false;
      launcherStyle = "island";
      dashOptions = {
        media = {
          waveProgress = false;
        };
      };
      networkPreference = "auto";
      cursorSettings = {
        dwl = {
          cursorHideTimeout = 0;
        };
        hyprland = {
          hideOnKeyPress = false;
          hideOnTouch = false;
          inactiveTimeout = 0;
        };
        niri = {
          hideAfterInactiveMs = 0;
          hideWhenTyping = false;
        };
        size = 24;
        theme = "System Default";
      };
      notepadUseMonospace = true;
      notepadFontFamily = "";
      notepadFontSize = 14;
      notepadShowLineNumbers = false;
      notepadTransparencyOverride = -1;
      notepadLastCustomTransparency = 0.7;
      soundsEnabled = true;
      useSystemSoundTheme = false;
      soundNewNotification = true;
      soundVolumeChanged = true;
      soundPluggedIn = true;
      acMonitorTimeout = 0;
      acLockTimeout = 0;
      acSuspendTimeout = 0;
      acSuspendBehavior = 0;
      acProfileName = "";
      batteryMonitorTimeout = 0;
      batteryLockTimeout = 0;
      batterySuspendTimeout = 0;
      batterySuspendBehavior = 0;
      batteryProfileName = "";
      batteryChargeLimit = 100;
      lockBeforeSuspend = false;
      loginctlLockIntegration = true;
      fadeToLockEnabled = true;
      fadeToLockGracePeriod = 5;
      fadeToDpmsEnabled = true;
      fadeToDpmsGracePeriod = 5;
      launchPrefix = "";
      syncModeWithPortal = true;
      terminalsAlwaysDark = false;
      runDmsMatugenTemplates = true;
      matugenTemplateGtk = true;
      matugenTemplateNiri = true;
      matugenTemplateHyprland = true;
      matugenTemplateMangowc = true;
      matugenTemplateQt5ct = true;
      matugenTemplateQt6ct = true;
      matugenTemplatePywalfox = true;
      matugenTemplateZenBrowser = true;
      matugenTemplateVesktop = true;
      matugenTemplateEquibop = true;
      matugenTemplateGhostty = true;
      matugenTemplateKitty = true;
      matugenTemplateFoot = true;
      matugenTemplateAlacritty = true;
      matugenTemplateNeovim = true;
      matugenTemplateWezterm = true;
      matugenTemplateDgop = true;
      matugenTemplateKcolorscheme = true;
      matugenTemplateVscode = true;
      matugenTemplateEmacs = true;
      notificationOverlayEnabled = false;
      modalDarkenBackground = true;
      lockScreenPowerOffMonitorsOnLock = false;
      lockAtStartup = false;
      enableFprint = true;
      maxFprintTries = 15;
      lockScreenInactiveColor = "#000000";
      notificationTimeoutLow = 5000;
      notificationTimeoutNormal = 5000;
      notificationTimeoutCritical = 0;
      notificationCompactMode = false;
      notificationPopupPosition = 0;
      notificationHistoryEnabled = true;
      notificationHistoryMaxCount = 50;
      notificationHistoryMaxAgeDays = 7;
      notificationHistorySaveLow = true;
      notificationHistorySaveNormal = true;
      notificationHistorySaveCritical = true;
      notificationRules = [ ];
      osdAlwaysShowValue = false;
      osdPosition = 0;
      osdVolumeEnabled = true;
      osdMediaVolumeEnabled = true;
      osdMediaPlaybackEnabled = true;
      osdBrightnessEnabled = true;
      osdIdleInhibitorEnabled = true;
      osdMicMuteEnabled = true;
      osdCapsLockEnabled = true;
      osdPowerProfileEnabled = false;
      osdAudioOutputEnabled = true;
      customPowerActionLock = "";
      customPowerActionLogout = "";
      customPowerActionSuspend = "";
      customPowerActionHibernate = "";
      customPowerActionReboot = "";
      customPowerActionPowerOff = "";
      updaterUseCustomCommand = false;
      updaterCustomCommand = "";
      updaterTerminalAdditionalParams = "";
      screenPreferences = { };
      showOnLastDisplay = { };
      displayProfiles = { };
      displayProfileAutoSelect = false;
      displayShowDisconnected = false;
      displaySnapToEdge = true;
      connectedFrameBarStyleBackups = { };
      barConfigs = [
        {
          autoHide = false;
          autoHideDelay = 250;
          borderColor = "surfaceText";
          borderEnabled = true;
          borderOpacity = 0.2;
          borderThickness = border-size;
          bottomGap = 0;
          centerWidgets = [
            {
              id = "music";
              enabled = true;
              mediaSize = 1;
              audioScrollMode = "volume";
            }
            {
              id = "clock";
              enabled = true;
              clockCompactMode = false;
            }
            "weather"
          ];
          clickThrough = false;
          enabled = true;
          fontScale = 1;
          gothCornerRadiusOverride = true;
          gothCornerRadiusValue = rounding + config.var.theme.gaps-in * 2;
          gothCornersEnabled = true;
          iconScale = 1;
          id = "default";
          innerPadding = 4;
          leftWidgets = [
            {
              id = "workspaceSwitcher";
              enabled = true;
              showWorkspaceIndex = false;
              showWorkspaceName = false;
              showWorkspacePadding = false;
              showWorkspaceApps = false;
              workspaceDragReorder = true;
              maxWorkspaceIcons = 3;
              workspaceAppIconSizeOffset = 0;
              groupWorkspaceApps = true;
              workspaceFollowFocus = false;
              showOccupiedWorkspacesOnly = false;
              reverseScrolling = false;
              dwlShowAllTags = false;
              workspaceColorMode = "default";
              workspaceOccupiedColorMode = "none";
              workspaceUnfocusedColorMode = "default";
              workspaceUrgentColorMode = "default";
              workspaceFocusedBorderEnabled = false;
              workspaceFocusedBorderColor = "primary";
              workspaceFocusedBorderThickness = 2;
            }
            {
              id = "focusedWindow";
              enabled = true;
              focusedWindowShowAppName = true;
            }
            {
              enabled = true;
              id = "dankPomodoroTimer";
            }
          ];
          maximizeWidgetIcons = false;
          maximizeWidgetText = false;
          name = "Main Bar";
          noBackground = false;
          openOnOverview = true;
          popupGapsAuto = true;
          popupGapsManual = 4;
          position = 0;
          rightWidgets = [
            "systemTray"
            "clipboard"
            {
              enabled = true;
              id = "sysmon";
              popout = "processes";
              metrics = [
                {
                  device = "cpu";
                  vals = [
                    "usage"
                  ];
                }
              ];
            }
            {
              enabled = true;
              id = "sysmon";
              popout = "processes";
              metrics = [
                {
                  device = "memory";
                  vals = [
                    "used"
                  ];
                }
              ];
            }
            "notificationButton"
            {
              id = "battery";
              enabled = true;
              batteryDirection = "vertical";
            }
            {
              id = "controlCenterButton";
              enabled = true;
              showNetworkIcon = true;
              showVpnIcon = true;
              showBluetoothIcon = true;
              showAudioIcon = true;
              showAudioPercent = false;
              showMicIcon = false;
              showMicPercent = false;
              showBrightnessIcon = false;
              showBrightnessPercent = false;
              showBatteryIcon = false;
              showPrinterIcon = false;
              showScreenSharingIcon = true;
            }
          ];
          screenPreferences = [
            "all"
          ];
          shadowColorMode = "surface";
          shadowIntensity = 0;
          shadowOpacity = 48;
          showOnLastDisplay = true;
          spacing = 0;
          squareCorners = true;
          transparency = transparency;
          visible = true;
          widgetOutlineColor = "surfaceText";
          widgetOutlineEnabled = true;
          widgetOutlineOpacity = 0.1;
          widgetOutlineThickness = border-size;
          widgetPadding = 10;
          widgetTransparency = 0.52;
          followInterfaceStyle = true;
          widgetFollowInterfaceStyle = false;
          attachToScreenEdge = false;
          island = true;
          dot = false;
          islandNotch = true;
          islandFloating = false;
          islandPlacement = "free";
        }
      ];
      desktopWidgetInstances = [ ];
      desktopWidgetGroups = [ ];
      builtInPluginSettings = {
        dms_qr_generator = {
          trigger = "qrg";
        };
        dms_power = {
          trigger = "pw";
        };
        dms_clipboard_search = {
          trigger = "cb";
        };
        dms_settings_search = {
          trigger = "?";
        };
      };
      clipboardEnterToPaste = false;
      launcherPluginVisibility = { };
      launcherPluginOrder = [ ];
      frameEnabled = false;
      configVersion = 54;
    };

    # Core features
    enableSystemMonitoring = true;
    enableVPN = false;
    enableDynamicTheming = false;
    enableAudioWavelength = false;
    enableCalendarEvents = true;
  };

  # Dux custom theme spec: https://duxlabs.dev/docs/dms/custom-themes
  xdg.configFile."dms/system.json".text =
    let
      c = config.lib.stylix.colors;
      colors = builtins.mapAttrs (k: v: "#${v}") {
        primary = c.base0D;
        primaryText = c.base00;
        primaryContainer = c.base0F;
        secondary = c.base0E;
        surfaceTint = c.base0D;

        background = c.base00;
        backgroundText = c.base05;
        surface = c.base00;
        surfaceText = c.base05;
        surfaceVariant = c.base01;
        surfaceVariantText = c.base04;
        surfaceContainerLowest = c.base00;
        surfaceContainerLow = c.base01;
        surfaceContainer = c.base01;
        surfaceContainerHigh = c.base02;
        surfaceContainerHighest = lib.colors.mixHex 0.2 c.base02 c.base03;

        outline = c.base03;

        error = c.base08;
        warning = c.base09;
        info = c.base0D;
      };
      accents = builtins.mapAttrs (k: v: "#${v}") {
        red = c.base08;
        orange = c.base09;
        yellow = c.base0A;
        green = c.base0B;
        teal = c.base0C;
        blue = c.base0D;
        purple = c.base0E;
        pink = c.base08;
      };
    in
    builtins.toJSON (
      colors
      // {
        name = "System";
        matugen_type = "scheme-tonal-spot";
        inherit accents;
      }
    );
}
