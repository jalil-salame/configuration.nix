{ lib, config, ... }:
let
  cfg = config.jhome;
in
{
  config = lib.mkIf cfg.enable {
    catppuccin = lib.mkMerge [
      {
        enable = lib.mkDefault cfg.styling.enable;
        autoEnable = lib.mkDefault false;

        bat.enable = true;
        btop.enable = true;
        delta.enable = true;
        eza.enable = true;
        fish.enable = true;
        fzf.enable = true;
        zellij.enable = true;
      }
      (lib.mkIf cfg.gui.enable {
        alacritty.enable = true;
        cursors.enable = true;
        fuzzel.enable = true;
        mako.enable = true;
        mpv.enable = true;
        zathura.enable = true;
      })
    ];

    home.pointerCursor.enable = lib.mkDefault (cfg.styling.enable && cfg.gui.enable);
  };
}
