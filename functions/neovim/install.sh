#!/bin/bash
readonly PARENT_PATH="/home/${SUDO_USER}/.cache/setuper"
readonly _local_file="${PARENT_PATH}/nvim-linux-x86_64.tar.gz"
readonly _release_url="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz"

wget -O "${_local_file}" "${_release_url}"
tar -zxvf "${_local_file}" -C "${PARENT_PATH}"

function copydirs(){
    src="${1}"
    dest="${2}"

    echo "${src}* -> ${dest}"
    cp -r "${src}"/* "${dest}"
}


copydirs "${PARENT_PATH}/nvim-linux-x86_64/share" "/home/${SUDO_USER}/.local/share"
copydirs "${PARENT_PATH}/nvim-linux-x86_64/lib"  "/home/${SUDO_USER}/.local/lib"
copydirs "${PARENT_PATH}/nvim-linux-x86_64/bin"  "/home/${SUDO_USER}/.local/bin"
copydirs "${PARENT_PATH}/nvim-linux-x86_64/man"  "/home/${SUDO_USER}/.local/share/man"
rm -f "${_local_file}" && echo -e "${_local_file} successfuly removed"

chown -R "${SUDO_USER}:${SUDO_USER}" "/home/${SUDO_USER}/.local"

su "${SUDO_USER}" -c 'nvim --version'