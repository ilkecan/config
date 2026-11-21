{
  config,
  user,
  ...
}:

let
  shell = user.shell.meta.mainProgram;
in
{
  assertions = [
    {
      assertion = config.programs.${shell}.enable;
      message = "`users/${user.name}.toml` names `${shell}` as the login shell, but `programs.${shell}.enable` is false.";
    }
  ];
}
