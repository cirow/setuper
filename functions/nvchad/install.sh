#!/bin/bash

function dependency_check(){
    NVIM_MININUM_VERSION="v0.11"
    echo "Running as $(whoami)"
    type -a nvim
    exit 0
    type -a nvim || (printf "\nnvim command failed. Have you installed Neovim?\nOutput:\n"; exit 1)
    echo "$(nvim --version)" | grep -q "${NVIM_MININUM_VERSION}" || (echo "Minimum version (${NVIM_MININUM_VERSION}) not found"; nvim --version; exit 1)
    which git || (printf "\ngit command failed. Have you installed git?\nOutput:\n"; exit 1)
    which gcc || (printf "\ngcc command failed. Have you installed gcc?\nOutput:\n"; exit 1)
    which make || (printf "\nmake command failed. Have you installed make?\nOutput:\n"; exit 1)
    which rg || (printf "\nrg command failed. Have you installed ripgrep?\nOutput:\n"; exit 1)    
}

export -f dependency_check

sudo -u "${SUDO_USER}" bash -c "$(declare -f dependency_check); dependency_check"

#git clone https://github.com/NvChad/starter ~/.config/nvim && nvim