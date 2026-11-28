#!/bin/bash -ex
Log=/tmp/userdata.log
echo "Enter" >> $Log

# File watchers: Increased fs.inotify.max_user_watches to 524288 to prevent VS Code workspace file watcher exhaustion.
echo "Configure inotify file watchers for VS Code" >> $Log
echo "fs.inotify.max_user_watches=524288" | sudo tee -a /etc/sysctl.conf
sudo sysctl -p

echo "Try apt update and upgrade" >> $Log
sudo apt update --yes
sudo apt upgrade --yes

echo "Try install packages" >> $Log
sudo apt install --yes apache2 php libapache2-mod-php zip git curl jq

echo "Try download from GitHub" >> $Log
# Run as ubuntu user.
su -l ubuntu << END
  curl https://raw.githubusercontent.com/evanychu/shell-alias/refs/heads/main/shell-alias > .bash_aliases
  git clone https://github.com/evanychu/website-infra.git
END

echo "Exit" >> $Log
