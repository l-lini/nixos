{ port }:
{ username, ... }:

{
  users.users.${username}.extraGroups = [
    "minecraft"
  ];
  services.minecraft-server = {
    enable = true;
    eula = true;
    openFirewall = true;
    declarative = true;
    dataDir = "/stay/minecraft";
    serverProperties = {
      server-port = port;
      difficulty = 3;
      motd = "Lini's server!";
      view-distance = 32;
    };
    jvmOpts = "-Xms4G -Xmx4G";
  };
}
