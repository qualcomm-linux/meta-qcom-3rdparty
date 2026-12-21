FILESEXTRAPATHS:prepend:rubikpi3 := "${THISDIR}/rubikpi3:"

SRC_URI:append:rubikpi3 = " \
    file://0001-ASoC-audioreach-allow-per-DAI-MI2S-and-jack-settings.patch \
    file://0002-ASoC-audioreach-add-RUBIK-Pi-3-sound-card-support.patch \
"
