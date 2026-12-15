FILESEXTRAPATHS:prepend:rubikpi3 := "${THISDIR}/rubikpi3:"

SRC_URI:append:rubikpi3 = " \
    file://0001-configs-Add-a-PAL-profile-for-RUBIK-Pi-3.patch \
    file://0002-systemd-Select-the-RUBIK-Pi-3-profile-at-boot.patch \
"

# The Qualcomm distro runs PipeWire and WirePlumber as system services.
PACKAGECONFIG[systemd-generator] = "--with-systemdsystemgeneratordir=${systemd_unitdir}/system-generators"
PACKAGECONFIG:append:rubikpi3:qcom-distro = " ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'systemd-generator', '', d)}"

PACKAGE_ARCH:rubikpi3 = "${MACHINE_ARCH}"

FILES:${PN}:append:rubikpi3 = " ${systemd_unitdir}/system-generators/rubikpi3-audio-generator"
