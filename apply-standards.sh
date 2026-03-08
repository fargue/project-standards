#!/bin/sh
set -e

# Get the absolute path to this project-standards directory, resolving symlinks
SCRIPT_PATH=$(readlink -f "$0")
STANDARDS_DIR=$(dirname "$SCRIPT_PATH")

echo "Using STANDARDS_DIR: $STANDARDS_DIR"

TARGET_DIR=${1:-$PWD}

echo "Applying AI standards to $TARGET_DIR..."

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Target directory does not exist."
    exit 1
fi

echo "Generating .cursorrules in $TARGET_DIR..."

# Start with the global rules
cat "$STANDARDS_DIR/.cursorrules" > "$TARGET_DIR/.cursorrules"

# If a local rules file exists, append it to the global rules
if [ -f "$TARGET_DIR/.cursorrules.local" ]; then
    echo "" >> "$TARGET_DIR/.cursorrules"
    echo "# --- Local Project Rules ---" >> "$TARGET_DIR/.cursorrules"
    echo "" >> "$TARGET_DIR/.cursorrules"
    cat "$TARGET_DIR/.cursorrules.local" >> "$TARGET_DIR/.cursorrules"
    echo "Appended local rules from .cursorrules.local"
fi

echo "Generating .editorconfig in $TARGET_DIR..."

# Start with the global config
cat "$STANDARDS_DIR/.editorconfig" > "$TARGET_DIR/.editorconfig"

# If a local config file exists, append it to the global config
if [ -f "$TARGET_DIR/.editorconfig.local" ]; then
    echo "" >> "$TARGET_DIR/.editorconfig"
    echo "# --- Local Project Rules ---" >> "$TARGET_DIR/.editorconfig"
    echo "" >> "$TARGET_DIR/.editorconfig"
    cat "$TARGET_DIR/.editorconfig.local" >> "$TARGET_DIR/.editorconfig"
    echo "Appended local rules from .editorconfig.local"
fi

# Apply .gitignore if it doesn't exist
if [ ! -f "$TARGET_DIR/.gitignore" ]; then
    echo "Copying standard .gitignore to $TARGET_DIR..."
    cp "$STANDARDS_DIR/.gitignore" "$TARGET_DIR/.gitignore"
    # append the .cursorrules file to the target directory .gitignore
    echo ".cursorrules" >> "$TARGET_DIR/.gitignore"
    echo ".editorconfig" >> "$TARGET_DIR/.gitignore"
else
    echo ".gitignore already exists in target directory. Skipping..."
fi

echo "Standards properly applied. $TARGET_DIR is now protected by global AI rules."
