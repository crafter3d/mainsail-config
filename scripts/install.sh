#!/bin/bash
set -euo pipefail

: "${HOME:=/home/$(whoami)}"
CONFIG_DIR="${HOME}/printer_data/config"
REPO_DIR="${HOME}/mainsail-config"
SRC_FILE="${REPO_DIR}/mainsail.cfg"
DST_FILE="${CONFIG_DIR}/mainsail.cfg"
MODE="${1:-${INSTALL_MODE:-symlink}}"

if [[ ! -d "${CONFIG_DIR}" || ! -f "${SRC_FILE}" ]]; then
    echo "Expected paths missing: CONFIG_DIR=${CONFIG_DIR}, SRC_FILE=${SRC_FILE}" >&2
    exit 1
fi

case "${MODE}" in
    symlink|copy)
        ;;
    *)
        echo "Unsupported install mode: ${MODE}. Supported values: symlink, copy" >&2
        exit 1
        ;;
esac

if [[ -L "${DST_FILE}" || -f "${DST_FILE}" ]]; then
    rm -f "${DST_FILE}"
elif [[ -d "${DST_FILE}" ]]; then
    rm -rf "${DST_FILE}"
fi

if [[ "${MODE}" == "symlink" ]]; then
    ln -s "${SRC_FILE}" "${DST_FILE}"
else
    install -m 0644 "${SRC_FILE}" "${DST_FILE}"
fi

echo "Installed mainsail.cfg in ${MODE} mode in ${CONFIG_DIR}"
