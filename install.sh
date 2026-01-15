#!/bin/bash

# Multi-GitHub Configuration Installer
# This script sets up Git with multiple identities (personal/company)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Git multi-account configuration..."

# Backup existing configs if they exist
if [ -f ~/.gitconfig ]; then
    echo "Backing up existing ~/.gitconfig to ~/.gitconfig.backup"
    cp ~/.gitconfig ~/.gitconfig.backup
fi

if [ -f ~/.gitconfig-personal ]; then
    echo "Backing up existing ~/.gitconfig-personal to ~/.gitconfig-personal.backup"
    cp ~/.gitconfig-personal ~/.gitconfig-personal.backup
fi

if [ -f ~/.gitconfig-company ]; then
    echo "Backing up existing ~/.gitconfig-company to ~/.gitconfig-company.backup"
    cp ~/.gitconfig-company ~/.gitconfig-company.backup
fi

# Copy config files
echo "Copying configuration files..."
cp "$SCRIPT_DIR/gitconfig" ~/.gitconfig
cp "$SCRIPT_DIR/gitconfig-personal" ~/.gitconfig-personal
cp "$SCRIPT_DIR/gitconfig-company" ~/.gitconfig-company

# Create directory structure
echo "Creating directory structure..."
mkdir -p ~/code/personal
mkdir -p ~/code/company

echo ""
echo "Installation complete!"
echo ""
echo "Directory structure:"
echo "  ~/code/personal/  -> Uses personal identity"
echo "  ~/code/company/   -> Uses company identity"
echo ""
echo "To verify, run:"
echo "  cd ~/code/personal && git config user.email"
echo "  cd ~/code/company && git config user.email"
