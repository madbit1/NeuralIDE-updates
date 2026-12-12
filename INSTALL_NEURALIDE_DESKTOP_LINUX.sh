#!/usr/bin/env sh
# One-time installer. Future updates use App updates inside the native app.
set -eu
umask 077
SOURCE='45e92f9ce8e9f975d51da598c348e6318ba2e7cb'
EXPECTED='d65c1a5823829baf5147966b70defca2ec74bbd2a8e55313cbaf18b5cdcf9293'
URL='https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/b913d2843f24f7fb2776b4d3719b494418782b2a/linux-x64/NeuralIDE-Linux-x64-Preview'
VERSION_DIR="$HOME/.local/share/NeuralIDE/preview-apps/$SOURCE"
for CHECK_PATH in "$HOME/.local/share/NeuralIDE" "$HOME/.local/share/NeuralIDE/preview-apps" "$VERSION_DIR" "$VERSION_DIR/NeuralIDE-Linux-x64-Preview" "$VERSION_DIR/installation.json"; do
    if [ -L "$CHECK_PATH" ]; then printf 'Linked installation path refused: %s\n' "$CHECK_PATH" >&2; exit 2; fi
done
mkdir -p "$VERSION_DIR"
TARGET="$VERSION_DIR/NeuralIDE-Linux-x64-Preview"
if [ ! -e "$TARGET" ]; then
    TEMPORARY="$(mktemp "$VERSION_DIR/.download-XXXXXXXX")"
    trap 'rm -f "$TEMPORARY"' EXIT HUP INT TERM
    curl --fail --location --proto '=https' --proto-redir '=https' "$URL" -o "$TEMPORARY"
    printf '%s  %s\n' "$EXPECTED" "$TEMPORARY" | sha256sum -c -
    chmod 700 "$TEMPORARY"
    # Never overwrite an unrelated or concurrent installation.
    ln "$TEMPORARY" "$TARGET"
    rm "$TEMPORARY"
    trap - EXIT HUP INT TERM
fi
printf '%s  %s\n' "$EXPECTED" "$TARGET" | sha256sum -c -
RECEIPT="$VERSION_DIR/installation.json"
# The native updater validates this managed installation before reusing it.
if [ ! -e "$RECEIPT" ]; then
    (set -C; printf '{"source_commit":"%s","device":"linux-x64","sha256":"%s","publisher_signature_verified":false,"peer_enrolled":false,"nydx_active":false}\n' "$SOURCE" "$EXPECTED" > "$RECEIPT")
fi
APPLICATIONS="$HOME/.local/share/applications"
mkdir -p "$APPLICATIONS"
DESKTOP="$APPLICATIONS/neuralide-desktop.desktop"
if [ -L "$DESKTOP" ] || { [ -e "$DESKTOP" ] && ! grep -qx 'X-NeuralIDE-Managed=true' "$DESKTOP"; }; then
    DESKTOP="$APPLICATIONS/neuralide-desktop-$SOURCE.desktop"
fi
if [ -L "$DESKTOP" ]; then printf 'Linked application shortcut refused.\n' >&2; exit 2; fi
ESCAPED="$(printf '%s' "$TARGET" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/%/%%/g' -e 's/\$/\\$/g' -e 's/`/\\`/g')"
printf '[Desktop Entry]\nType=Application\nName=NeuralIDE Desktop\nExec="%s"\nTerminal=false\nCategories=Development;\nX-NeuralIDE-Managed=true\n' "$ESCAPED" > "$DESKTOP"
printf 'Installed NeuralIDE Desktop 1.57.0. Use the NeuralIDE Desktop application shortcut.\n'
printf 'Close older windows. Existing models, chats, identity and wallet were preserved.\n'
exec "$TARGET" "$@"
