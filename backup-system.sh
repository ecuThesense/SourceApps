cp -r ~/.bashrc ~/Projects/SourceApps/
cp -r ~/.emacs ~/Projects/SourceApps/
cp -r ~/Templates/ ~/Projects/SourceApps/

exec ~/Projects/SourceApps/neovim/backup.sh
exec ~/Projects/SourceApps/gnome/keybindings-export.sh

git add ~/Projects/SourceApps/. && git commit -m "config backup" && git push
