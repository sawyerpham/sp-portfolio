#!/bin/sh
set -eu
cd /home/ubuntu/portfolio
git -C repo pull --ff-only --quiet
rsync -rc --delete repo/img/ site/img/
rsync -c repo/index.html site/index.html
echo "deployed $(git -C repo rev-parse --short HEAD)"
