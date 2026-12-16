{
  ...
}:

{
  programs.zellij.settings.keybinds = {
    _props.preset = "default";

    locked._children = [
      {
        bind = {
          _args = [ "Alt z" ];
          SwitchToMode = "Normal";
        };
      }
    ];

    _children = [
      {
        shared_except = {
          _args = [ "locked" ];
          _children = [
            {
              bind = {
                _args = [ "Alt z" ];
                SwitchToMode = "Locked";
              };
            }
          ];
        };
      }
    ];
  };
}
