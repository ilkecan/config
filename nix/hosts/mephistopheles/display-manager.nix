{
  owner,
  ...
}:

{
  services.greetd = {
    enable = true;
    settings = {
      initial_session = {
        user = owner.name;
        command = "niri-session";
      };
    };
  };

  services.displayManager.regreet = {
    # https://github.com/rharish101/ReGreet
    enable = true;
    settings = {
    };
  };
}
