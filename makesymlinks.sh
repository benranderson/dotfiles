#!/bin/bash
############################
# makesymlinks.sh
# Create home-directory symlinks for the files in this repository's dotfiles directory.
############################

########## Variables

# repository directory
basedir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
# files to link
dir=${basedir}/dotfiles
# old dotfiles backup directory
olddir=~/dotfiles_old

##########

# create dotfiles_old in homedir
echo "Creating $olddir for backup of any existing dotfiles in ~"
mkdir -p $olddir
echo "...done"

# change to the directory containing the files to link
echo "Changing to the $dir directory"
cd "$dir"
echo "...done"

# move any existing dotfiles in homedir to dotfiles_old directory, then create symlinks 
for file in *; do
    echo "Moving any existing dotfiles from ~ to $olddir"
    mv ~/.$file ~/dotfiles_old/
    echo "Creating symlink to $file in home directory."
    ln -sv $dir/$file ~/.$file
    if [[ $file == *.sh ]]; then
        chmod +x ~/.$file
    fi
done
