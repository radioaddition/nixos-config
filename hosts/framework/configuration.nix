{
  lib,
  pkgs,
  ...
}:
{
  # Define system hostname
  networking.hostName = "framework";

  # Enable ROCM support
  nixpkgs.config.rocmSupport = true;

  # Extend timeout of home-manager service so it doesn't fail
  systemd.services.home-manager-radioaddition.serviceConfig.TimeoutStartSec = lib.mkForce 600;

  # Disable usbguard toggle for usb hotspot
  services.usbguard.enable = false;

  # Enable fingerprint reader support
  services.fprintd = {
    enable = true;
    # tod = {
    #   enable = true;
    #   driver = pkgs.libfprint-2-tod1-goodix;
    # };
  };

  # Improve sound quality
  hardware.framework.laptop13.audioEnhancement = {
    enable = true;
    # Turn base speaker volume up to max before setting to true
    hideRawDevice = false;
  };

  # Set host-specific variables for gaming mode
  # specialisation.gaming-mode.configuration = {
  #   jovian.steam.desktopSession = "gnome";
  #   services.displayManager.gdm.enable = lib.mkForce false;
  # };

}
