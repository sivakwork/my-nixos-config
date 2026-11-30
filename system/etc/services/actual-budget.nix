{ hostName, ... }:

if hostName == "server" then {
  virtualisation.oci-containers.containers.actual-budget = {
    image = "docker.io/actualbudget/actual-server:latest";
    ports = [ "0.0.0.0:5006:5006" ];
    volumes = [ "actual-budget-data:/data" ];
  };
  networking.firewall.allowedTCPPorts = [ 5006 ];
} else { }