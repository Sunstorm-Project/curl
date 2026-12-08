PKG_CODE="SSTca"
VERSION="2026.11.05"
URL="https://curl.se/ca/cacert-2026-11-05.pem"
SHA256="427c064216761a1e72a8b30f0d954d08cb6e4435a82091fb865afd20c8497285"

build_ca_certificates() {
    banner "Building: ca-certificates ${VERSION}"
    local dest="${STAGING}/ca-certificates"
    local source="${SOURCES}/cacert-2026-11-05.pem"
    rm -rf "$dest"
    download "${URL}" "${source}"
    verify_sha256 "${source}" "${SHA256}"
    # Pin the dated upstream artifact, never a moving cacert.pem endpoint.
    [ "$(grep -c '^-----BEGIN CERTIFICATE-----$' "${source}")" = 118 ] \
        || die "Unexpected CA bundle certificate count"
    mkdir -p "${dest}${PREFIX}/share/ca-certificates" "${dest}${PREFIX}/etc/ssl"
    # Include staging prefix parents; caller umask must not make trust
    # directories writable by other users.
    find "${dest}" -type d -exec chmod 0755 {} +
    cp "${source}" "${dest}${PREFIX}/share/ca-certificates/cacert.pem"
    chmod 0644 "${dest}${PREFIX}/share/ca-certificates/cacert.pem"
    ln -s ../../share/ca-certificates/cacert.pem "${dest}${PREFIX}/etc/ssl/cert.pem"
    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/ca-certificates"
}
