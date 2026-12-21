FILESEXTRAPATHS:prepend:rubikpi3 := "${THISDIR}/rubikpi3:"

SRC_URI:append:rubikpi3 = " \
    file://0001-pal-Allow-sound-cards-to-override-use-case-mappings.patch \
    file://0002-configs-qcs6490-Add-RUBIK-Pi-3-audio-routing.patch \
"

PACKAGE_ARCH:rubikpi3 = "${MACHINE_ARCH}"
RDEPENDS:${PN}:append:rubikpi3 = " audioreach-acdb-rubikpi3"
