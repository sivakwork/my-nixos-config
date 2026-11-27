{ config, lib, pkgs, projectLib, hostName, ... }:
let
  condition = hostName == "server" || hostName == "node" || hostName == "nixos";
  mkIfHost = projectLib.mkif_host;
in
{
  powerManagement.cpuFreqGovernor = lib.mkIf condition "performance";
}