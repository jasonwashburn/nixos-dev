{ config, pkgs, ... }: {

  environment.systemPackages = with pkgs; [
    git
    neovim
    curl
    wget
  ];

  users.users.jason = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];  # wheel = sudo access
  };

  services.openssh.enable = true;

  system.stateVersion = "24.11";
}
