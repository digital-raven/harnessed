# Option for monitor settings.
#
# ```
# imports = [
#   inputs.harnessed.hyprland.monitors
# ];
#
# harnessed.hyprland.monitors = [
#   ",preferred,auto,auto" # Personal monitor settings here.
# ];
# ```
#
# See https://wiki.hypr.land/0.49.0/configuring/monitors/
#
# Example dual-monitor setup with specific refresh rates.
# Coordinates are positive to the right and down.
#
# Use `hyprctl monitors` to map your values.
#
#          1920
#           ↓
#       0┌┄┄┌─────┐┄┄┄ x
#   1080→┟──┤     │
#        ┞──┴─────┘
#        ┊
#        y
#
#   # The format is "name, resolution, position (x,y), scale"
#   harnessed.hyprland.monitors = [
#     "DP-6, 1920x1080@164.95500, 0x1080, 1"  # Left.
#     "HDMI-A-2, 3840x2160@119.88Hz, 1920x0, 1" # Right.
#   ];
#
{
  config,
  lib,
  ...
}: let
  cfg = config.harnessed.hyprland;
in {
  options.harnessed.hyprland.monitors = lib.mkOption {
    description = "Configure monitors. See `hyprctl monitors`";
    type = lib.types.listOf lib.types.str;
    default = [
      ",preferred,auto,auto"
    ];
  };

  config.wayland.windowManager.hyprland.settings.monitor = cfg.monitors;
}
