{
  self,
  ...
}:

let
  name = "check-trufflehog";
in
{
  perSystem =
    { pkgs, ... }:
    {
      checks.${name} =
        pkgs.runCommand name
          {
            nativeBuildInputs = with pkgs; [ trufflehog ];
            __impure = true;
          }
          ''
            trufflehog filesystem ${self} --github-actions --fail --results=verified
            touch $out
          '';
    };
}
