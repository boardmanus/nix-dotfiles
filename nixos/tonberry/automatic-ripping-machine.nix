{
  pkgs,
  config,
  lib,
  ...
}:

let
  baseFolder = "/home/arm";
  #baseFolder = "/var/lib/arm";
  configFolder = "/etc/arm";
  handbrakeArgs = preset: "--preset-import-file '${configFolder}/handbrake/${preset}.json'";
  HB_PRESET_DVD = "mkv_720p30_x265";
  uid = 950;
  gid = config.users.groups.media.gid;
in
{

  age = {
    identityPaths = [ "/home/craig/.ssh/id_ed25519_agenix" ];
    secrets.omdbapi.file = ../../secrets/omdbapi.age;
  };

  services.automatic-ripping-machine = {
    enable = true;
    enableTranscoding = true;
    settings = {
      DISABLE_LOGIN = true;
      WEBSERVER_IP = "127.0.0.1";
      WEBSERVER_PORT = 27570;
      OMDB_API_KEY = config.age.secrets.omdbapi.path;
      DATE_FORMAT = "%Y-%m-%d %H:%M:%S";
      RAW_PATH = "${baseFolder}/raw/";
      TRANSCODE_PATH = "${baseFolder}/transcoded/";
      # Media will be put into movies/ and shows/ subdirectories
      COMPLETED_PATH = "${baseFolder}/completed/";
      # TODO: remove when config is final
      LOGLEVEL = "DEBUG";
      DELRAWFILES = false;

      # HandBrake
      inherit HB_PRESET_DVD;
      HB_ARGS_DVD = handbrakeArgs HB_PRESET_DVD;
    };
  };

  # ---

  users.users.arm = {
    group = "media";
    inherit uid;
  };

  systemd.services."arm@".serviceConfig.ReadWritePaths = [
    "${baseFolder}"
  ];

  systemd.tmpfiles.settings."50-arm-handbrake-presets" = {
    "${configFolder}/handbrake"."L+".argument = toString ./handbrake;
    "${baseFolder}/completed/movies"."L+".argument = "${baseFolder}/movies/";
    "${baseFolder}/completed/shows"."L+".argument = "${baseFolder}/series/";
  };
}
