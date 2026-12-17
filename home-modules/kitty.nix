{ pkgs, isNixOS, ... }:
{
  programs.kitty = {
    enable = true;
    font.name = "Paper Mono";
    package = if isNixOS then pkgs.kitty else null;
    themeFile = "ayu";

    settings = {
      shell = if isNixOS then "${pkgs.nushell.outPath}/bin/nu" else "fish";
      linux_display_server = "wayland";
      remember_window_size = !isNixOS;

      window_padding_width = 36;

      background_opacity = "0.9";
      confirm_os_window_close = 0;

      copy_on_select = true;
      clipboard_control = "write-clipboard read-clipboard write-primary";
      font_size = if pkgs.stdenv.hostPlatform.isLinux then 14 else 20;
      disable_ligatures = "always";

      cursor = "none";
      cursor_background = "none";
      cursor_trail = 0;
      cursor_blink_interval = "0.5 ease-in-out ";
      cursor_stop_blinking_after = 10.0;
    };
  };
}
