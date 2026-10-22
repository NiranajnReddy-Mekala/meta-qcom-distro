# The upstream recipe installs /var/lib/swtpm-localca owned by root:root.
# libvirt runs swtpm_setup as tss:tss to provision per-VM TPM state, which
# calls swtpm_localca to issue EK certificates and needs write access to
# this directory. Fix the ownership so swtpm_setup succeeds on first use.
FILESEXTRAPATHS:prepend := "${THISDIR}:"

SRC_URI += "file://swtpm-localca.conf"

do_install:append() {
    install -d ${D}${nonarch_libdir}/tmpfiles.d
    install -m 0644 ${UNPACKDIR}/swtpm-localca.conf \
        ${D}${nonarch_libdir}/tmpfiles.d/swtpm-localca.conf
}

FILES:${PN} += "${nonarch_libdir}/tmpfiles.d/swtpm-localca.conf"
