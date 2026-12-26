#!/bin/bash
# Picks the Snappier Server CLI to run. Prints "<binary path> <version>" on stdout.
# Asks snappierserver.app for the latest stable release, downloads it once (verified with the
# publisher's minisign key) into the persistent /data folder and uses it. If the site is
# unreachable or anything fails, the newest of the cached and the build-time binary is used.
set -uo pipefail

SITE="https://snappierserver.app"
PUBKEY="RWTX5W4+F8l4vXGixpj7+eZtv1u4zxGZRdOMcxMzuQowFbYKm51XfcW0"
CACHE="/data/snappier-cli"
BAKED_BIN="/usr/local/bin/snappier-server"
BAKED_VER="${SNAPPIER_SERVER_VERSION:-0}"

log() { echo "[snappier-update] $*" >&2; }

case "$(uname -m)" in
    aarch64|arm64) ARCH="arm64" ;;
    x86_64|amd64) ARCH="x64" ;;
    *) log "Unsupported architecture $(uname -m)"; echo "${BAKED_BIN} ${BAKED_VER}"; exit 0 ;;
esac

cached_bin() { echo "${CACHE}/$1/snappier-server-cli-v$1-linux-${ARCH}"; }

# True when version $1 is newer than version $2 ("2.0.7-15" style).
is_newer() {
    [ "$1" != "$2" ] && [ "$(printf '%s\n%s\n' "${1//-/.}" "${2//-/.}" | sort -V | tail -n1)" = "${1//-/.}" ]
}

newest_local() {
    local v=""
    [ -s "${CACHE}/current" ] && v="$(head -n1 "${CACHE}/current")"
    if [ -n "${v}" ] && [ -x "$(cached_bin "${v}")" ] && is_newer "${v}" "${BAKED_VER}"; then
        echo "$(cached_bin "${v}") ${v}"
    else
        echo "${BAKED_BIN} ${BAKED_VER}"
    fi
}

fetch() {
    local ver="$1" url="$2" tmp bin
    tmp="$(mktemp -d)"
    if ! curl -fsSL -m 600 -o "${tmp}/cli.zip" "${url}" \
        || ! curl -fsSL -m 60 -o "${tmp}/cli.zip.minisig" "${url}.minisig"; then
        log "Download of ${ver} failed"; rm -rf "${tmp}"; return 1
    fi
    if ! minisign -Vm "${tmp}/cli.zip" -x "${tmp}/cli.zip.minisig" -P "${PUBKEY}" -q; then
        log "Signature check of ${ver} FAILED, not using it"; rm -rf "${tmp}"; return 1
    fi
    mkdir -p "${tmp}/x" && unzip -q -o "${tmp}/cli.zip" -d "${tmp}/x" || { rm -rf "${tmp}"; return 1; }
    bin="$(find "${tmp}/x" -maxdepth 2 -type f -name "snappier-server-cli-v${ver}-linux-${ARCH}" | head -n1)"
    [ -n "${bin}" ] || { log "Unexpected archive layout in ${ver}"; rm -rf "${tmp}"; return 1; }
    # The release zip does not keep the executable bit.
    find "${tmp}/x" -maxdepth 2 -type f \( -name "snappier*" -o -name "*.sh" -o -name "*.bin" \) -exec chmod +x {} +
    mkdir -p "${CACHE}" && rm -rf "${CACHE:?}/${ver}" && mv "$(dirname "${bin}")" "${CACHE}/${ver}"
    rm -rf "${tmp}"
}

RES="$(curl -fsSL -m 30 "${SITE}/latest.json" | jq -er --arg arch "${ARCH}" '"\(.version) \(.cli.linux[$arch].url)"' 2>/dev/null)" || RES=""
read -r VER URL <<<"${RES}"

if ! [[ "${VER:-}" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9]+)?$ ]] || [ -z "${URL:-}" ]; then
    log "Could not determine the latest version, using the newest local one"
    newest_local; exit 0
fi

if ! is_newer "${VER}" "${BAKED_VER}"; then
    log "Latest version ${VER} is not newer than the built-in ${BAKED_VER}"
    echo "${BAKED_BIN} ${BAKED_VER}"; exit 0
fi

if [ ! -x "$(cached_bin "${VER}")" ]; then
    log "New version ${VER} found, downloading"
    fetch "${VER}" "${URL}" || { newest_local; exit 0; }
fi

echo "${VER}" > "${CACHE}/current"
# Keep the two newest cached builds.
ls -1dt "${CACHE}"/[0-9]* 2>/dev/null | tail -n +3 | xargs -r rm -rf
echo "$(cached_bin "${VER}") ${VER}"
