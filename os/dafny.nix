{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    dafny
    dotnet-sdk
  ];
}
