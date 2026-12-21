SUMMARY = "AudioReach calibration for RUBIK Pi 3"
DESCRIPTION = "Audio calibration database and matching workspace for the QCS6490 DSP."
HOMEPAGE = "https://github.com/rubikpi-ai/audioreach-conf"

LICENSE = "BSD-3-Clause-Clear"
LIC_FILES_CHKSUM = "\
    file://LICENSE;md5=3f680835f0cdf0afbe30eb923da6ffec \
    file://ar-acdb/acdbdata/debian/copyright;md5=0866b9508dfa3dae90e14192f5c42732 \
"

PV = "1.0+git"

SRC_URI = "git://github.com/rubikpi-ai/audioreach-conf.git;protocol=https;branch=qcs6490-rubikpi3"
SRCREV = "07ec5f672f9e1f40770e227717592c0a12b42a5a"

inherit allarch

do_configure[noexec] = "1"
do_compile[noexec] = "1"

do_install() {
    # Graph Manager derives this directory name from the ALSA card name.
    install -D -m 0644 -t ${D}${sysconfdir}/acdbdata/QCS6490_Thundercomm_RubikPi3 \
        ${S}/ar-acdb/acdbdata/qcs6490/rubikpi3/acdb_cal.acdb \
        ${S}/ar-acdb/acdbdata/qcs6490/rubikpi3/workspaceFileXml.qwsp
    install -D -m 0644 ${S}/ar-acdb/acdbdata/debian/copyright \
        ${D}${docdir}/${BPN}/copyright
}

# Ship the redistribution notice with the calibration data.
FILES:${PN} += "${docdir}/${BPN}"
FILES:${PN}-doc:remove = "${docdir}"
