{ pkgs, ... }:
{
  # iio-sensor-proxy for the accelerometer (auto-rotate)
  hardware.sensor.iio.enable = true;

  # Stable path for the touchscreen + let the logged-in user read it (for lisgd).
  # Must sort before 73-seat-late.rules, otherwise the uaccess tag is ignored.
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-touchscreen.rules" ''
      SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCHSCREEN}=="1", SYMLINK+="input/touchscreen", TAG+="uaccess"
    '')
  ];
}
