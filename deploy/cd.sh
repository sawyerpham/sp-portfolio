#!/bin/sh
set -eu
cd /home/ubuntu/portfolio
git -C repo pull --ff-only --quiet
rsync -rc --delete repo/img/ site/img/
rsync -c repo/index.html site/index.html
rsync -rc --delete repo/school-vault-sync/ site/school-vault-sync/
echo "deployed $(git -C repo rev-parse --short HEAD)"
