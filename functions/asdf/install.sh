#!/bin/bash
VERSION="v0.18.0"
CACHE_DIR="/home/${SUDO_USER}/.cache/setuper/asdf"
mkdir -p "${CACHE_DIR}"
wget -O "${CACHE_DIR}/asdf.tar.gz" "https://github.com/asdf-vm/asdf/releases/download/${VERSION}/asdf-${VERSION}-linux-amd64.tar.gz"
chown -R "${SUDO_USER}":"${SUDO_USER}" "${CACHE_DIR}"
ls -lah "${CACHE_DIR}"

echo ":: Extracting file ::"
tar -zxC ${CACHE_DIR} -f "${CACHE_DIR}/asdf.tar.gz" 
ls "${CACHE_DIR}"
[[ -f "${CACHE_DIR}/asdf" ]] || (echo "asdf binary not found after extracted ${CACHE_DIR}/asdf.tar.gz"; exit 1)
DESTINATION="/home/${SUDO_USER}/.local/bin"
echo ":: Moving from ${CACHE_DIR}/asdf to ${DESTINATION}/ ::"
mv "${CACHE_DIR}/asdf" "${DESTINATION}/"

# Clean cache
rm -rf "${CACHE_DIR}"
echo ":: Cache cleared ::"
