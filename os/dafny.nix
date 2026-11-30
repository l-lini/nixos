{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.dafny ];
}
