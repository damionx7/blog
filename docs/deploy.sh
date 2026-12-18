#!/bin/zsh

rm -rf site
mkdocs build
/usr/bin/rsync -avr --delete-after --delete-excluded site/ thedoc:/var/www/jekyll
