{ config, pkgs, ... }:
let 
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-26.05.tar.gz";
in 
{
  imports =
    [ 
      ./hardware-configuration.nix
      (import "${home-manager}/nixos")
    ];
  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.long = import ./home.nix;
  boot.loader.systemd-boot.enable = false;
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.device = "nodev";
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "nixos"; 
  networking.networkmanager.enable = true;
  programs.nm-applet.enable = true;
  time.timeZone = "Asia/Ho_Chi_Minh";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "vi_VN";
    LC_IDENTIFICATION = "vi_VN";
    LC_MEASUREMENT = "vi_VN";
    LC_MONETARY = "vi_VN";
    LC_NAME = "vi_VN";
    LC_NUMERIC = "vi_VN";
    LC_PAPER = "vi_VN";
    LC_TELEPHONE = "vi_VN";
    LC_TIME = "vi_VN";
  };
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.windowManager.i3.enable = true;
  programs.dms-shell.enable = true;
  security.polkit.enable = true;
  programs.nix-ld.enable = true;
  programs.hyprland.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  services.printing.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  users.users."long" = {
    isNormalUser = true;
    description = "long";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
       discord
    ];
  };
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;
    environment.systemPackages = with pkgs; [
      wget
      vscode
      flatpak
      gparted
      fastfetch
      grub2
      kitty
      hyprpolkitagent
      noctalia
      rofi
      cloudflare-warp
      thunar
      git
      unzip
      zenity
      xdg-desktop-portal-gtk
      xz
      steam 
      steam-run
      protonup-qt
      polkit_gnome
      python3
    ];
  fonts.packages = with pkgs; [
    inconsolata
  ];
  system.stateVersion = "26.05"; # Did you read the comment?
  services.flatpak.enable = true;
  
programs.nix-ld.libraries = with pkgs; [
  icu
];
}
