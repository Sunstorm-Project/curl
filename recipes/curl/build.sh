PKG_CODE="SSTcurl"
VERSION="8.19.0"
URL="https://curl.se/download/curl-8.19.0.tar.gz"
SHA256="2a2c11db4c122691aa23b4363befda1bfd801770bfebf41e1d21cee4f2ab0f71"

build_curl() {
    banner "Building: curl ${VERSION}"
    local dest="${STAGING}/curl"
    rm -rf "$dest" "${WORK}/curl-${VERSION}"

    download "${URL}" "${SOURCES}/curl-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/curl-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/curl-${VERSION}.tar.xz"

    # Patch configure to not add -Werror-implicit-function-declaration
    sed -i 's/-Werror-implicit-function-declaration//g' "${WORK}/curl-${VERSION}/configure"

    std_cross_build curl "${WORK}/curl-${VERSION}" "$dest" \
        --with-openssl="${SYSROOT}${PREFIX}" \
        --with-zlib="${SYSROOT}${PREFIX}" \
        --without-libpsl \
        --without-brotli \
        --without-zstd \
        --without-libidn2 \
        --without-nghttp2 \
        --disable-ldap \
        --disable-nls \
        --disable-werror \
        CPPFLAGS="${COMMON_CPPFLAGS}" \
        LIBS="${COMMON_LIBS} -lssl -lcrypto -lz"

    # Stage for downstream
    cp "${dest}${PREFIX}/lib"/libcurl.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r "${dest}${PREFIX}/include"/curl "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/curl"
}
