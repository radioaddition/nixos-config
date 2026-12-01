{ pkgs, lib, inputs, ... }:
let
  unstable = inputs.unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  unstable-ext = inputs.unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.gnomeExtensions;
in
{
  services.xserver.enable = true;

  ### Enable the GNOME Desktop Environment.
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome = {
      enable = true;
      extraGSettingsOverridePackages = [ pkgs.mutter ];
    };
  };

  # Force apps to use native wayland
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Use GSConnect instead of default kdeconnect
  programs.kdeconnect.package = pkgs.gnomeExtensions.gsconnect;

  # Exclude some preinstalled GNOME apps
  environment.gnome.excludePackages = with pkgs; [
    yelp
    cheese
    simple-scan
    totem
    gnome-tour
    gnome-software
    gnome-weather
    epiphany
  ];

  ### Configure keymap in X11
  services.xserver = {
    xkb = {
      layout = "us";
      variant = "";
    };
  };

  # GNOME Extensions
  users.users.radioaddition.packages =
    (with pkgs.gnomeExtensions; [
      alphabetical-app-grid
      appindicator
      unstable-ext.appindicator-hider
      blur-my-shell
      caffeine
      dash-to-dock
      forge
      gsconnect
      logo-menu
      pop-shell
      quick-settings-audio-devices-renamer
      reboottouefi
      tailscale-qs
      tasks-in-panel
      wiggly
      xwayland-indicator
      zen
    ])
    ++ (with pkgs; [ pop-launcher ]);
}
