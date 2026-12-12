#!/bin/sh
set -eu
webroot=/home/ymoepkke/public_html
backup=/home/ymoepkke/backups-elisa-landing
mkdir -p "$backup" "$webroot/media" "$webroot/fonts"
if ! grep -q '^DirectoryIndex index.html index.php$' "$webroot/.htaccess"; then
  cp -p "$webroot/.htaccess" "$backup/htaccess-$(date +%Y%m%d-%H%M%S)"
  printf '\n# Homepage Elisa Carosi\nDirectoryIndex index.html index.php\n' >> "$webroot/.htaccess"
fi
cp -R media/. "$webroot/media/"
cp -R fonts/. "$webroot/fonts/"
cp index.html "$webroot/index.html"
cp richiesta.php "$webroot/richiesta.php"
cp robots.txt "$webroot/robots.txt"
cp sitemap.xml "$webroot/sitemap.xml"
