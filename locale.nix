{ lib, ... }:

{
  time.timeZone = "America/Bahia";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = lib.genAttrs [
    "LC_ADDRESS" "LC_IDENTIFICATION" "LC_MEASUREMENT" "LC_MONETARY" "LC_NAME"
    "LC_NUMERIC" "LC_PAPER" "LC_TELEPHONE" "LC_TIME"
  ] (_: "pt_BR.UTF-8");

  services.xserver.xkb = { layout = "us"; variant = "alt-intl"; };
  console.useXkbConfig = true;

}
