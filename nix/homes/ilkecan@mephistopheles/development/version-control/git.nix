{
  config,
  ...
}:

{
  programs.git = {
    enable = true;

    signing = {
      format = "openpgp";
      key = "76CC66062AEBDD5C34CB1797FA2693580F3C44C5";
      signByDefault = true;
    };

    settings = {
      alias = {
        pclone = "clone --filter=blob:none";
      };

      checkout = {
        defaultRemote = "origin";
      };

      core = {
        autocrlf = "input";
        editor = config.home.sessionVariables.EDITOR;
      };

      diff = {
        # https://dandavison.github.io/delta/color-moved-support.html
        colorMoved = "default";
      };

      init = {
        defaultBranch = "main";
      };

      push = {
        followTags = true;
      };

      user = {
        email = "ilkecan@protonmail.com";
        name = "İlkecan Bozdoğan";
      };
    };
  };
}
