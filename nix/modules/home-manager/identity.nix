{
  user,
  ...
}:

{
  home = {
    username = user.name;
    homeDirectory = "/home/${user.name}";
  };
}
