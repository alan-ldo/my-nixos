{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the grub EFI boot loader.
  boot.loader = {
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      useOSProber = true;
    };
    efi.canTouchEfiVariables = true;
    systemd-boot.enable = false;
  };

  networking.hostName = "nixos"; # Define your hostname.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Set your time zone.
  time.timeZone = "America/Manaus";

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [
      "pt_BR.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
    ];
  };
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
    useXkbConfig = false;
  };

  # GPU settings
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = false;
    prime = {
      sync.enable = false;
      offload.enable = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:2:0:0";
    };
  };

  # CPU power save
  powerManagement.cpuFreqGovernor = "powersave";

  # Enables support for bluetooth
  hardware.bluetooth.enable = true;

  # Main services
  services = {

    # Enable the X11 windowing system.
    xserver = {
      enable = true;
      videoDrivers = [ "modesetting" "nvidia" ];
      windowManager.i3.enable = true;
      xkb.layout = "us";

      # Running X without a display manager
      displayManager.startx = {
        enable = true;
        generateScript = true;
         extraCommands = ''
          xrdb -load .Xresources
        '';
      };
    };

    # Enable power save
    thermald.enable = true; # CPU power save
    tlp.enable = true; # Power management with tlp

    # Enable sound.
    pipewire = {
      enable = true;
      pulse.enable = true;
    };

    # Enable the OpenSSH daemon.
    openssh.enable = true;

#    Enable touchpad support (enabled default in most desktopManager).
#    libinput.enable = true;

#    Enable CUPS to print documents.
#    services.printing.enable = true;
  };

  # Enable Docker Container
  virtualisation.docker.enable = true;

  users.mutableUsers = false;

  # Define the users accounts.
  users.users = {
    root = {
      hashedPassword = "$6$9zXedFK2Eh/OIPTh$aBc7wEQKu78tYudXlx546le3iazZe4P62dfMHsjMwz1pGKpQQ1.RqeIjy9fsdryuSPvBKHpPNdjtPE9D5EYDg.";
    };
    aland = {
      isNormalUser = true;
      home = "/home/aland";
      description = "alan, the master of this system";
      shell = pkgs.zsh;
      extraGroups = [ "wheel" "networkmanager" "docker" "dialout" "plugdev" ];
      hashedPassword = "$6$H20uuBOPnYjIRhno$jR0LTSKjpsI9ZlVwhShzwqpDrJdcS6AyXGGMuDe7ZwNHINrVz2QEaDXSlQVN3wSPgjzAly4kphNQPuyS4CaYr.";
    };
  };

  hardware.enableAllFirmware = true; # firmwares proprietarios

  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;

  environment = {
    # List shell packages
    shells = with pkgs; [ bash zsh ];

    # List packages installed in system profile.
    systemPackages = with pkgs; [
      # Terminal and shell
      neovim tmux alacritty starship stow
      
      # System utils
      neofetch brightnessctl xclip bluez wget git ripgrep powertop
      unzip gnutar unrar
      
      # Interface
      firefox rofi feh polybar
      
      # Development
      gcc arduino python3 android-studio
    ];
  };

  # List fonts installed in system profile.
   fonts.packages = with pkgs; [
     nerd-fonts.jetbrains-mono
   ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # prognupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix).
  system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.05"; # Did you read the comment?

}

