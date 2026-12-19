#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE_NAME="moe-clock-preview"
FORMFACTOR="${1:-planar}"
SIZE="${2:-640x320}"

if ! podman image exists "$IMAGE_NAME"; then
    echo ">>> Собираю образ $IMAGE_NAME (один раз)..."
    podman build -t "$IMAGE_NAME" "$SCRIPT_DIR"
fi

ARGS=(
    --rm
    --security-opt label=disable
    -v "${SCRIPT_DIR}:/plasmoid:ro"
    -v "/etc/localtime:/etc/localtime:ro"
    -e "HOME=/tmp/moe-home"
    -e "LANG=C.UTF-8"
    -e "LC_ALL=C.UTF-8"
    -e "QT_GRAPHICSSYSTEM=raster"
    -e "LIBGL_ALWAYS_SOFTWARE=1"
    -e "QT_QUICK_BACKEND=software"
    -e "QT_FORCE_STDERR_LOGGING=1"
)

# Prefer X11/XWayland to avoid rootless Podman UID-mapping overhead on Wayland sockets
if [[ -n "${DISPLAY:-}" && -d /tmp/.X11-unix ]]; then
    if command -v xhost >/dev/null 2>&1; then
        xhost +local: >/dev/null 2>&1 || true
    fi
    ARGS+=(
        -e "DISPLAY=${DISPLAY}"
        -e "QT_QPA_PLATFORM=xcb"
        -v "/tmp/.X11-unix:/tmp/.X11-unix:ro"
    )
elif [[ -n "${WAYLAND_DISPLAY:-}" && -S "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/${WAYLAND_DISPLAY}" ]]; then
    RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
    ARGS+=(
        --userns=keep-id
        -e "XDG_RUNTIME_DIR=/tmp/xdg-runtime"
        -e "WAYLAND_DISPLAY=${WAYLAND_DISPLAY}"
        -e "QT_QPA_PLATFORM=wayland"
        -v "${RUNTIME_DIR}/${WAYLAND_DISPLAY}:/tmp/xdg-runtime/${WAYLAND_DISPLAY}:ro"
    )
else
    echo "Ошибка: не найден ни DISPLAY, ни WAYLAND_DISPLAY." >&2
    exit 1
fi

echo ">>> Запускаю plasmoidviewer (formfactor=${FORMFACTOR}, size=${SIZE})..."
exec podman run "${ARGS[@]}" "$IMAGE_NAME" \
    bash -c "mkdir -p /tmp/moe-home/.local/share/plasma/plasmoids && ln -sfn /plasmoid /tmp/moe-home/.local/share/plasma/plasmoids/org.kde.plasma.moeclock && exec dbus-run-session plasmoidviewer -a org.kde.plasma.moeclock -f '${FORMFACTOR}' -s '${SIZE}'"
