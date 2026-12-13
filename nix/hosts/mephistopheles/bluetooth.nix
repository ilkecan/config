{
  ...
}:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;

    # BAP (LE Audio) needs kernel ISO sockets, which are still opt-in
    # experimental as of Linux 7.3. Without them the plugin only logs errors.
    # Re-enable once ISO sockets are on by default or an LE Audio device is
    # used.
    disabledPlugins = [ "bap" ];

    settings = {
      General = {
        Experimental = true;
        # FastConnectable = true;
      };
    };
  };
}
