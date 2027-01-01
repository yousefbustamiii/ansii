#!/usr/bin/env bash
set -euo pipefail

# ANSI color constants
readonly CYAN="\033[96m"
readonly GREEN="\033[92m"
readonly RED="\033[91m"
readonly RESET="\033[0m"

# Installation constants
readonly BIN_NAME="ansii"
readonly SITE_URL="https://ansii.is-a.dev"
readonly GITHUB_USER="yousefbustamiii"
readonly BINARY_URL="https://github.com/${GITHUB_USER}/${BIN_NAME}/releases/latest/download/${BIN_NAME}"
readonly GLOBAL_BIN_DIR="/usr/local/bin"
readonly TARGET_PATH="${GLOBAL_BIN_DIR}/${BIN_NAME}"

TEMP_DIR=""

print_blank() {
    printf "\n"
}

print_banner() {
    print_blank
    printf "${CYAN}"
    cat <<'EOF'
 █████╗ ███╗   ██╗███████╗██╗██╗
██╔══██╗████╗  ██║██╔════╝██║██║
███████║██╔██╗ ██║███████╗██║██║
██╔══██║██║╚██╗██║╚════██║██║██║
██║  ██║██║ ╚████║███████║██║██║
╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚═╝╚═╝
EOF
    printf "${RESET}"
    print_blank
    printf "Ansii — Terminal ASCII Banner Generator Installer\n"
    print_blank
}

print_step() {
    printf "${CYAN}%s${RESET}\n" "$1"
    print_blank
}

print_success() {
    printf "${GREEN}%s${RESET}\n" "$1"
    print_blank
}

print_error() {
    printf "${RED}%s${RESET}\n" "$1"
    print_blank
}

fail_and_exit() {
    print_error "$1"
    exit 1
}

cleanup() {
    if [[ -n "${TEMP_DIR}" && -d "${TEMP_DIR}" ]]; then
        rm -rf "${TEMP_DIR}"
    fi
}

trap cleanup EXIT

verify_environment() {
    if [[ "$(uname -s)" != "Darwin" ]]; then
        fail_and_exit "Error: ${BIN_NAME} is currently built for macOS only."
    fi

    if ! command -v curl >/dev/null 2>&1; then
        fail_and_exit "Error: curl is required to download ${BIN_NAME}."
    fi
}

download_binary() {
    print_step "Downloading ${BIN_NAME} from GitHub Releases..."

    TEMP_DIR="$(mktemp -d)"
    local download_path="${TEMP_DIR}/${BIN_NAME}"

    if ! curl -fSL --progress-bar "${BINARY_URL}" -o "${download_path}"; then
        print_blank
        fail_and_exit "Error: Failed to download ${BIN_NAME}. Nothing was installed. Please try again."
    fi

    chmod +x "${download_path}"
    print_blank
}

install_global() {
    local download_path="${TEMP_DIR}/${BIN_NAME}"
    print_step "Installing ${BIN_NAME} globally to ${TARGET_PATH}..."

    if [[ -d "${GLOBAL_BIN_DIR}" && -w "${GLOBAL_BIN_DIR}" ]]; then
        if ! cp "${download_path}" "${TARGET_PATH}" || ! chmod +x "${TARGET_PATH}"; then
            rm -f "${TARGET_PATH}" 2>/dev/null || true
            fail_and_exit "Error: Failed to install ${BIN_NAME} to ${TARGET_PATH}. Please try again."
        fi
        return 0
    fi

    if ! sudo -p "Password required to install ${BIN_NAME} to ${GLOBAL_BIN_DIR}: " sh -c \
        "mkdir -p '${GLOBAL_BIN_DIR}' && cp '${download_path}' '${TARGET_PATH}' && chmod +x '${TARGET_PATH}'" </dev/tty; then
        print_blank
        sudo rm -f "${TARGET_PATH}" 2>/dev/null || true
        fail_and_exit "Error: Global installation to ${TARGET_PATH} failed. Nothing was installed. Please run the installer again."
    fi

    print_blank
}

verify_installation() {
    if [[ ! -x "${TARGET_PATH}" ]]; then
        fail_and_exit "Error: Verification failed. ${TARGET_PATH} is not installed. Please try again."
    fi

    print_success "Installed ${BIN_NAME} to ${TARGET_PATH}! Run '${BIN_NAME}' from anywhere in your terminal."
    printf "More info: %s\n" "${SITE_URL}"
    print_blank
}

main() {
    print_banner
    verify_environment
    download_binary
    install_global
    verify_installation
}

main "$@"
