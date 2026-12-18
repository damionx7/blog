#!/bin/zsh

source venv/bin/activate
python -m mkdocs build -s -d site
/usr/bin/rsync -avr --delete-after --delete-excluded site/ server.ts:/var/www/jekyll
