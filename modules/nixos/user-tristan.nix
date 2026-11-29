{ pkgs, ... }:

{
  users.users.tristan = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      tree
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDZVLStwmxT0sVSFSt745kD9XbW0NFrxUxWPDOpdsdIQ tristan.m.peterson@gmail.com" #mac
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB+tOB1anVoDw4te8afTRBCaEWsT8ARO6pg1CsTh9E70 tristan.m.peterson@gmail.com" #jensen
    ];
  };
}
