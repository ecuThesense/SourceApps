# su - && apt update && apt upgrade -y && apt install doas -y
# vi /etc/doas.conf
# permit persist username as root
# chown root:root /etc/doas.conf
# chmod 0400 /etc/doas.conf
# apt purge sudo && apt autoremove -y
doas apt update && doas apt upgrade -y && doas apt full-upgrade -y && doas apt autoremove -y
doas apt install git fzf firefox-esr thunderbird gimp libreoffice timeshift htop imagemagick ffmpeg mat2 metadata-cleaner secrets celluloid foomatic-db cups cups-pk-helper curl tealdeer wget manpages man-db laptop-detect mc converseen emacs mintstick
doas apt install ripgrep fd-find
# doas apt install gnome-software-plugin-flatpak flatpak -y

cp ~/Projects/SourceApps/.bashrc ~/.bashrc
cp -r ~/Projects/SourceApps/Templates/ ~/

exec ~/Projects/SourceApps/gnome/keybindings-import.sh
exec ~/Projects/SourceApps/neovim/install.sh

doas exec ~/Projects/SourceApps/Vimix-Grub/install.sh

curl -L -o ~/.local/bin/gradia https://github.com/pkgforge-dev/Gradia-AppImage/releases/download/1.13.0%402026-10-22_1792688704/Gradia-1.13.0-anylinux-x86_64.AppImage

chmod u+x *
bin-import ~/apps/

# source ~/.bashrc
# doas update-alternatives --config x-terminal-emulator
# gsettings set org.gnome.desktop.default-applications.terminal exec '/usr/bin/gnome-terminal.wrapper'
# gsettings set org.gnome.desktop.default-applications.terminal exec-arg '-e'
# * 0  /usr/bin/gnome-terminal.wrapper   40   auto mode
