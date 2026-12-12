#!/usr/bin/env sh
# One-time installer. Future updates use App updates inside the native app.
set -eu
umask 077
SOURCE='a992eb3d91b17c734a8f7ede758688d5efde5f92'
EXPECTED='742ebc06362f7e894e567437049fbdc0c250573ee0595f369b42f2a759fa6f95'
URL='https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/5cf7430b8ae5e578d9d9f8eab9f3333f7a37a7c6/linux-x64/NeuralIDE-Linux-x64-Preview'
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
printf 'Installed NeuralIDE Desktop 1.56.0. Use the NeuralIDE Desktop application shortcut.\n'
printf 'Close older windows. Existing models, chats, identity and wallet were preserved.\n'
exec "$TARGET" "$@"
