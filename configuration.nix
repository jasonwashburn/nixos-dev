{
  config,
  pkgs,
  modulesPath,
  ...
}:
{

  imports = [
    "${modulesPath}/virtualisation/lxc-container.nix"
    ./incus.nix
    ./orbstack.nix
  ];

  environment.systemPackages = with pkgs; [
    git
    curl
    wget
  ];

  programs.zsh.enable = true;

  programs.nix-ld.enable = true;

  users.users.wburn = {
    uid = 501;
    isSystemUser = true;
    group = "users";
    createHome = true;
    home = "/home/wburn";
    homeMode = "700";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "orbstack"
    ];
  };

  security.sudo.wheelNeedsPassword = false;
  users.mutableUsers = false;

  time.timeZone = "America/Chicago";

  networking = {
    dhcpcd.enable = false;
    useDHCP = false;
    useHostResolvConf = false;
  };

  systemd.network = {
    enable = true;
    networks."50-eth0" = {
      matchConfig.Name = "eth0";
      networkConfig = {
        DHCP = "ipv4";
        IPv6AcceptRA = true;
      };
      linkConfig.RequiredForOnline = "routable";
    };
  };

  system.stateVersion = "25.11";
}
