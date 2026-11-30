{ config, inputs, ... }:

{
  imports = [ inputs.pinry.nixosModules.default ];

  age.secrets.pinry-secret-key.file = ../secrets/pinry-secret-key.age;

  services.pinry = {
    enable = true;
    domain = "pins.jaysa.net";
    secretKeyFile = config.age.secrets.pinry-secret-key.path;
    allowRegistrations = true;
  };
}
