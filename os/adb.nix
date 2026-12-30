{ username, pkgs, ... }:

{
  environment.systemPackages = [ pkgs.android-tools ];
  users.users.${username}.extraGroups = [ "adbusers" ];
}
