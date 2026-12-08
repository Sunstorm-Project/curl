The 2026-11-05 Mozilla CA bundle is distributed by curl:
https://curl.se/docs/caextract.html

Dated source: https://curl.se/ca/cacert-2026-11-05.pem
Published checksum: https://curl.se/ca/cacert-2026-11-05.pem.sha256
SHA-256: 427c064216761a1e72a8b30f0d954d08cb6e4435a82091fb865afd20c8497285
Size: 200116 bytes; 118 certificates. Retrieved and matched 2026-11-11.
License: Mozilla Public License 2.0, as documented by curl's extraction page
and the bundle header. This is public trust data, not machine credentials.

The package owns /opt/sst/share/ca-certificates/cacert.pem and the relative
/opt/sst/etc/ssl/cert.pem symlink used by OpenSSL. Local trust additions belong
in a separately managed configuration; upgrades replace this public bundle.
Mozilla's browser-specific name constraints are not included in the PEM export.
