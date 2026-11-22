{config, pkgs, lib, ...}:
 let
        mod = "Mod4";
   in
{
  home.username = "long";
  home.homeDirectory = "/home/long";
  home.stateVersion = "26.05";



  programs.bash = {
    enable = true;
    shellAliases = {
      osu = "steam-run ~/.local/bin/osu-wine";
      nixos-rebuild = "sudo nixos-rebuild switch";
      hello = "echo lo con cac";
    };
    initExtra = ''
      export PS1='\[\e[38;5;201m\]nhap vao di cu\[\e[0m\] \W \\$ '
    '';
  };


 xsession.windowManager.i3 = {
    enable = true;
    config = {
      startup = [
        { command = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";}
        { command = "feh --bg-scale /home/long/Downloads/chisatobg1.png";}
      ];
      gaps = {
       top = 10;
       left = 10;
       right = 10;
       bottom = 10;
      };
       modifier = mod;
       keybindings = lib.mkOptionDefault {
         "${mod}+Return" = "exec kitty";
         "${mod}+w" = "exec firefox";
         "${mod}+e" = "exec pcmanfm";
         "${mod}+h" = "exec rofi -show drun";
         "${mod}+c" = "exec code";
         "${mod}+q" = "kill";
         "XF86AudioRaiseVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ +5%";
         "XF86AudioLowerVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ -5%";
       };
    };
  };


  home.packages = with pkgs; [
    bat
    gimp
    i3lock
    i3status
    quickshell
    vlc
    kdePackages.kdenlive
    obs-studio
    icu
  ];
}