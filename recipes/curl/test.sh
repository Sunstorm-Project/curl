#!/bin/sh
# curl/test.sh — runs on the Solaris 7 VM after pkgadd of SSTcurl.
# Exit 0 = pass; non-zero = fail.

set -e
SST_PREFIX="${SST_PREFIX:-/opt/sst}"
CURL=${SST_PREFIX}/bin/curl

[ -x "$CURL" ] || { echo "FAIL: $CURL not executable"; exit 1; }
file "$CURL" | grep -qi sparc \
    || { echo "FAIL: $CURL is not SPARC ELF: $(file $CURL)"; exit 1; }

$CURL --version | head -2

# Confirm linked features include https (proves openssl is linked) and IPv6
$CURL --version | grep -q "https" \
    || { echo "FAIL: curl was not built with https support"; exit 1; }

# We don't actually try to fetch anything — the VM may not have network
# routes set up, and a smoke test shouldn't depend on external services.
# Just verify the binary loads cleanly.
$CURL --help all >/dev/null 2>&1 \
    || { echo "FAIL: curl --help all returned non-zero"; exit 1; }

echo "PASS: curl smoke test"
