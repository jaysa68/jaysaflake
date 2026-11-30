{ ... }:

{
  services.karakeep = {
    enable = true;
    extraEnvironment = {
      NEXTAUTH_URL = "https://karakeep.jaysa.net";
    };
  };
  services.caddy.virtualHosts."karakeep.jaysa.net".extraConfig = ''
    reverse_proxy 127.0.0.1:3000
  '';
}
