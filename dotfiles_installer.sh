#!/bin/bash

# Script Name: dotfiles_installer.sh
# Author: GJS (homelab-alpha)
# Date: 2026-12-24T08:30:00+01:00
# Version: 1.2.0

# Description:
# This script installs or uninstalls the dotfiles. Before the first installation
# it copies the existing dotfiles to ~/dotfiles-backup/before-installation, and
# an uninstallation puts that backup back. Git must be installed for an
# installation.

# Usage: ./dotfiles_installer.sh
# The script shows a menu to choose between installing and uninstalling the
# dotfiles.

# Examples:
# - To install dotfiles: Run the script and select "Install dotfiles".
# - To uninstall dotfiles: Run the script and select "Uninstall dotfiles".

# Notes:
# - The script expects this repository in $HOME/dotfiles.
# - An installation removes .git, .github, and .gitignore from $HOME/dotfiles,
#   so that folder is no longer a Git repository.
# - A next installation does not change the first backup. It copies the current
#   dotfiles to ~/dotfiles-backup/before-installation-<date>-<time>.
# - An uninstallation first copies the current dotfiles to
#   ~/dotfiles-backup/before-uninstallation, then removes them, restores the
#   first backup, and removes $HOME/dotfiles. The restored backup is renamed to
#   ~/dotfiles-backup/restored-<date>-<time>, so a new installation starts with
#   a new first backup. After an error, $HOME/dotfiles stays in place.
# - The script never copies, removes, or restores ~/.bash_history.

# Backup of the dotfiles from before the first installation
FIRST_BACKUP="$HOME/dotfiles-backup/before-installation"

# Dotfiles that the script backs up and removes
DOTFILES=(~/.bash_* ~/.bash-* ~/.bashrc ~/.gitconfig ~/.gitignore_global ~/.nano ~/.nanorc ~/.profile ~/.selected_editor ~/.tmux.conf ~/.vimrc ~/.zshrc)

# Function to check if Git is installed
check_git() {
    if ! command -v git &>/dev/null; then
        echo "Git is not installed. Please install Git before running this script."
        exit 1
    fi
}

# Function to copy the existing dotfiles to a backup directory
copy_to_backup() {
    local backup_dir="$1"
    local file
    mkdir -p "$backup_dir" || return 1

    # Loop through each file and check if it exists before copying
    for file in "${DOTFILES[@]}"; do
        if [ "$file" = "$HOME/.bash_history" ]; then
            continue
        elif [ -e "$file" ]; then
            cp -r "$file" "$backup_dir" || {
                echo "Error: Unable to create backup for $file" >&2
                return 1
            }
            echo "Backup created for $file"
        else
            echo "Skipping $file as it does not exist"
        fi
    done
}

# Function to copy the existing dotfiles to a backup before the installation
create_backup() {
    local backup_dir="$FIRST_BACKUP"

    # Keep the first backup: it holds the original dotfiles
    if [ -d "$backup_dir" ]; then
        backup_dir="$FIRST_BACKUP-$(date '+%Y%m%d-%H%M%S')"
    fi

    # Use the final name only for a complete backup
    rm -rf "$FIRST_BACKUP.partial"
    copy_to_backup "$FIRST_BACKUP.partial" &&
        mv "$FIRST_BACKUP.partial" "$backup_dir" || return 1
    echo "Backup completed at: $backup_dir"
}

# Function to copy the dotfiles, .bash-script, and .nano to $HOME and to create
# ~/.versioning
install_dotfiles() {

    if [ -d "$HOME/dotfiles/dotfiles" ]; then

        find "$HOME/dotfiles/dotfiles" -name '.bash_*' -exec cp {} "$HOME" \; &&
            cp "$HOME/dotfiles/dotfiles/.bashrc" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.gitconfig" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.gitignore_global" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.nanorc" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.selected_editor" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.tmux.conf" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.vimrc" "$HOME" &&
            cp "$HOME/dotfiles/dotfiles/.zshrc" "$HOME" &&
            cp -r "$HOME/dotfiles/.bash-script" "$HOME" &&
            cp -r "$HOME/dotfiles/.nano" "$HOME" &&
            if [ ! -d "$HOME/.versioning" ]; then
                mkdir "$HOME/.versioning"
            fi

        rm -rf "$HOME/dotfiles/.git" "$HOME/dotfiles/.github" "$HOME/dotfiles/.gitignore"

        echo "dotfiles successfully installed"

    else
        echo "Error: dotfiles directory not found" >&2
        exit 1
    fi
}

# Function to copy the current dotfiles to a backup before the uninstallation
backup_files() {
    local backup_dir="$HOME/dotfiles-backup/before-uninstallation"
    copy_to_backup "$backup_dir" || return 1
    echo "Backup completed at: $backup_dir"
}

# Function to check that the backup from before the installation exists
check_backup() {
    if [ ! -d "$FIRST_BACKUP" ]; then
        echo "Error: $FIRST_BACKUP not found, nothing was removed" >&2
        return 1
    fi
}

# Function to remove dotfiles
remove_dotfiles() {
    local file
    for file in "${DOTFILES[@]}"; do
        if [ "$file" = "$HOME/.bash_history" ]; then
            continue
        fi
        rm -rf "$file" || {
            echo "Error: Unable to remove $file" >&2
            return 1
        }
    done
    echo "dotfiles successfully removed"
}

# Function to restore the backup that was made before the first installation
restore_backup() {
    local file
    for file in "$FIRST_BACKUP"/.[!.]*; do
        # A backup of an older version of this script can hold .bash_history
        if [ ! -e "$file" ] || [ "${file##*/}" = ".bash_history" ]; then
            continue
        fi
        cp -a "$file" "$HOME" || {
            echo "Error: Unable to restore $file" >&2
            return 1
        }
    done
    mv "$FIRST_BACKUP" "$HOME/dotfiles-backup/restored-$(date '+%Y%m%d-%H%M%S')" || return 1
    echo "Backup successfully restored"
}

# Main function for installation
install() {
    create_backup &&
        install_dotfiles &&
        echo "$(date '+%Y-%m-%d %H:%M:%S') - dotfiles installation completed" >>"$HOME/dotfiles.log" &&
        echo "Installation completed. Check ~/dotfiles.log for details."
}

# Main function for uninstallation
uninstall() {
    if check_backup &&
        backup_files &&
        remove_dotfiles &&
        sleep 0.5 &&
        restore_backup; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') - dotfiles uninstallation completed" >>"$HOME/dotfiles.log"
        echo "Uninstallation completed. Check ~/dotfiles.log for details."
        sleep 0.5
        rm -rf ~/dotfiles
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - dotfiles uninstallation encountered errors" >>"$HOME/dotfiles.log"
        echo "Uninstallation encountered errors, so ~/dotfiles was not removed. Check ~/dotfiles.log for details."
        return 1
    fi
}

# Display menu for action selection
echo "Welcome to the dotfiles installation/uninstallation tool"
echo "1. Install dotfiles"
echo "2. Uninstall dotfiles"
read -r -p "Enter your choice: " choice
if [ "$choice" == "1" ]; then
    check_git
    install
elif [ "$choice" == "2" ]; then
    uninstall
else
    echo "Invalid choice. Exiting."
fi
