{
  host,
  ...
}:

{
  sops.defaultSopsFile = ../../../secrets/hosts/${host.name}.yaml;
}
