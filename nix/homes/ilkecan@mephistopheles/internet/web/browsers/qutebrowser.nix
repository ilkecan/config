{
  pkgs,
  ...
}:

{
  programs.qutebrowser = {
    enable = true;
    # TODO: use stable once 26.05 drops the eMudhra knownVulnerabilities entry
    package = pkgs.unstable.qutebrowser;

    settings = {
      url.start_pages = [
      ];
    };
  };
}
