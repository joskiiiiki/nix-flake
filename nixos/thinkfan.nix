{ ... }:
{
  # The firmware fan curve only reacts ~7-10s into a load, by which time the CPU
  # is already throttling at 96C. Drive the fan from the CPU package sensor instead.
  # Needs a reboot after enabling (thinkpad_acpi has to load with fan_control=1).
  services.thinkfan = {
    enable = true;

    # hwmonN numbers change between boots, so match by driver name
    sensors = [
      {
        type = "hwmon";
        query = "/sys/class/hwmon";
        name = "coretemp";
        indices = [ 1 ]; # package temperature
      }
    ];

    # [ level low high ]: step down below low, up above high
    levels = [
      [ 0 0 60 ]
      [ 2 52 68 ]
      [ 4 58 75 ]
      [ 7 64 85 ]
      [ "level full-speed" 74 32767 ]
    ];

    # poll every second, no extra bias on temperature spikes
    extraArgs = [ "-s" "1" "-b" "0" ];
  };
}
