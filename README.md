### Table of Contents

* Getting Started
* Setting up new Profiles
* Potential Issues
* Notes
* Change Log

### Getting Started

Clone to your new box and symlink your profiles to the repo. For example:

```bash
# Create iCloud shortcut
ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs ~/iCloud

git clone https://github.com/nmlau/profiles.git ~/iCloud/System/Sync/settings/active

ln -s ~/iCloud/System/Sync/settings/active/bash_profile ~/.bash_profile
ln -s ~/iCloud/System/Sync/settings/active/bashrc ~/.bashrc
ln -s ~/iCloud/System/Sync/settings/active/emacs ~/.emacs
ln -s ~/iCloud/System/Sync/settings/active/vimrc ~/.vimrc
ln -s ~/iCloud/System/Sync/settings/active/zshrc ~/.zshrc
```

### Setting up new profiles

```bash
cp -r ~/.tmuxinator ~/iCloud/System/Sync/settings/active/tmuxinator # This line only needed for initial setup
ln -s ~/iCloud/System/Sync/settings/active/tmuxinator ~/.tmuxinator
```

```bash
# Make sure to install Package Control, Plain Tasks, Pretty Json first
# Rough guide (changed up some steps for my setup), https://adamdehaven.com/blog/how-to-sync-sublime-text-packages-and-settings-across-multiple-computers-with-dropbox/
cd ~/Library/Application\ Support/Sublime\ Text\ 3/Packages
mv User User.bak
ln -s ~/iCloud/System/Sync/settings/active/sublimetext/User
```

### Potential Issues

### Notes

* Resources aren't symlinked, just put here to save

### Change Log

* 06/01/16: Removed lib/key-bindings.zsh, moved custom bindkeys in it to zshrc. This allows ohmyzsh to update and consolidiates setup
* 06/21/19: Moving to dropbox for easier syncing
* 12/07/25: Moving from Dropbox to iCloud