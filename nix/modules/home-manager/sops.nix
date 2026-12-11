{
  user,
  ...
}:

{
  sops.defaultSopsFile = ../../../secrets/users/${user.name}.yaml;
}
