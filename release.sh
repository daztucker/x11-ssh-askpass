#!/bin/sh
#
# Create release on a branch.
#
# usage: ./release.sh 1.n.m
#
# Author: Darren Tucker (dtucker@dtucker.net) Jan 2027
# Placed in the public domain.

set -ex

rel="$1"

case "$rel" in
'')	echo "usage: $0 1.n.m"; exit 1;;
v*)	echo "usage: $0 1.n.m"; exit 1;;
esac

git checkout main

# Update the version and date so main remains accurate.
sed -i.bak "s/^\(AC_INIT(\[x11-ssh-askpass\],\[\)[^]]*/\1$rel/" configure.ac
rm -f configure.ac.bak

sed -i.bak "s/^\.Dd .*/.Dd $(LC_ALL=C date '+%B %e, %Y' | tr -s ' ')/" \
    x11-ssh-askpass.man.in
rm -f x11-ssh-askpass.man.in.bak

git add configure.ac x11-ssh-askpass.man.in
git commit -m "Release v${rel}." configure.ac x11-ssh-askpass.man.in

# Create release branch.
git branch v${rel}
git checkout v${rel}
./branch.sh

