# su - && apt update && apt upgrade -y && apt install doas -y
# vi /etc/doas.conf
# permit persist username as root
# chown root:root /etc/doas.conf
# chmod 0400 /etc/doas.conf
# apt purge sudo && apt autoremove -y
doas apt update && doas apt upgrade -y && doas apt full-upgrade -y && doas apt autoremove -y
doas apt install git fzf firefox-esr thunderbird gimp libreoffice timeshift htop imagemagick ffmpeg mat2 metadata-cleaner secrets celluloid foomatic-db cups cups-pk-helper curl wl-clipboard make clang cmake ninja-build rustup meson just tealdeer wget manpages man-db laptop-detect golang-go gnupg gcc mc converseen emacs gnome-multi-writer
doas apt install ripgrep fd-find
# doas apt purge foot-terminfo gnome-software-plugin-flatpak flatpak -y && doas apt autoremove -y

cp ~/Projects/SourceApps/.bashrc ~/.bashrc
cp -r ~/Projects/SourceApps/AdwaitaMono/ ~/.local/share/fonts/
#rm -rf ~/.config/alacritty/
#cp -r ~/SourceApps/alacritty/ ~/.config/
fc-cache -fv
cp -r ~/Projects/SourceApps/Templates/ ~/
exec ~/Projects/SourceApps/gnome/keybindings-import.sh
exec ~/Projects/SourceApps/neovim/install.sh
doas exec ~/Projects/SourceApps/Vimix-Grub/install.sh

mkdir -p ~/apps/
curl -L -o ~/.local/bin/gradia https://github.com/pkgforge-dev/Gradia-AppImage/releases/download/1.13.0%402026-10-22_1792688704/Gradia-1.13.0-anylinux-x86_64.AppImage
curl -L -o ~/.local/bin/impression https://github.com/pkgforge-dev/Impression-AppImage/releases/download/3.8.0-1%402026-10-22_1792689451/Impression-3.8.0-1-anylinux-x86_64.AppImage

chmod u+x *
bin-import ~/apps/

# source ~/.bashrc
# doas update-alternatives --config x-terminal-emulator
# gsettings set org.gnome.desktop.default-applications.terminal exec '/usr/bin/gnome-terminal.wrapper'
# gsettings set org.gnome.desktop.default-applications.terminal exec-arg '-e'
# * 0  /usr/bin/gnome-terminal.wrapper   40   auto mode
