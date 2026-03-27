#!/bin/bash
set -euo pipefail

: "${HOME:=/home/$(whoami)}"
CONFIG_DIR="${HOME}/printer_data/config"
REPO_DIR="${HOME}/mainsail-config"
SRC_FILE="${REPO_DIR}/mainsail.cfg"
DST_FILE="${CONFIG_DIR}/mainsail.cfg"

if [[ ! -d "${CONFIG_DIR}" || ! -f "${SRC_FILE}" ]]; then
    echo "Expected paths missing: CONFIG_DIR=${CONFIG_DIR}, SRC_FILE=${SRC_FILE}" >&2
    exit 1
fi

if [[ -L "${DST_FILE}" ]]; then
    rm -f "${DST_FILE}"
elif [[ -d "${DST_FILE}" ]]; then
    rm -rf "${DST_FILE}"
elif [[ -f "${DST_FILE}" ]]; then
    rm -f "${DST_FILE}"
fi

install -m 0644 "${SRC_FILE}" "${DST_FILE}"

echo "Refreshed mainsail.cfg copy in ${CONFIG_DIR}"
