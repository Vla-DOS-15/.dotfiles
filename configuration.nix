{ config, pkgs, ... }:

{
  # Налаштування GRUB для вибору між NixOS та Windows
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  programs.zsh.enable = true;
  users.users.vlad = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  networking.networkmanager.enable = true;
  nixpkgs.config.allowUnfree = true;

  # Кешування для надшвидкого завантаження Niri (без компіляції)
  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://niri.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
    ];
  };

  # Розгортання локального сервера MySQL
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
  };

  environment.systemPackages = with pkgs; [
    git
    wget
    fuzzel
    kitty
    firefox
    zed-editor
  ];

  services.xserver.enable = true;
  services.libinput.enable = true;

  # Обов'язкова умова: Niri має бути увімкнено на системному рівні, щоб DankGreeter його побачив[cite: 1]
  programs.niri.enable = true; 

  # Налаштування DankGreeter (замінює SDDM)[cite: 1]
  programs.dank-material-shell.greeter = {
    enable = true;
    compositor.name = "niri"; # Вказуємо, що сесія за замовчуванням — Niri[cite: 1]
  };

  # Налаштування відеокарти NVIDIA
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
  };

  system.stateVersion = "26.05";
}