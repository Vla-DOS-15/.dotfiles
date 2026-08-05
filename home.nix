{ config, pkgs, dms, niri, danksearch, ... }:

{
  imports = [
    dms.homeModules.dank-material-shell
    dms.homeModules.niri
    niri.homeModules.niri
    danksearch.homeModules.dsearch # Модуль файлового пошуку DankSearch[cite: 1]
  ];

  # Вмикаємо Niri через Home Manager[cite: 1]
  programs.niri.enable = true;

  programs.dank-material-shell = {
    enable = true;
    enableSystemMonitoring = true;
    enableDynamicTheming = true;
    
    # Інтеграція з Niri[cite: 1]
    niri = {
      enableSpawn = true;    
    };
  };

  # Вмикаємо швидкий файловий пошук для лаунчера[cite: 1]
  programs.dsearch.enable = true;

  # Вимикаємо стандартний polkit від niri-flake, щоб уникнути конфліктів з вбудованим агентом DMS[cite: 1]
  systemd.user.services.niri-flake-polkit.enable = false;

  # Інтеграція Kitty як основного терміналу
  programs.kitty.enable = true;

  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "toml" "rust" ];
    userSettings = {
      theme = {
        mode = "system";
        dark = "One Dark";
        light = "One Light";
      };
      vim_mode = true;
    };
  };

  home.stateVersion = "26.05";
}