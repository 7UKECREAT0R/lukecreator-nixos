#!/usr/bin/env bash

RED="\e[31m"
GREEN="\e[32m"
RC="\e[0m"

root="$(dirname $0)"
mode="$1"

echo "Working in $root"
cd $root

# commit all changes to git so the flake knows about it
git add -A

# try rebuilding
nixos-rebuild switch --flake .

# success?
if [[ $? == 0 ]] ; then
  echo -e "${GREEN}Build succeeded!${RC}"
  sleep 1

  # show me what I changed
  git diff --staged --minimal

  # prompt for a description of the changes
  read -r -p "Write commit message: " COMMITMSG
  echo "Got commit message '${COMMITMSG:=unknown}'"

  # add flake.lock update
  git add -A
  git commit -m "${COMMITMSG}"
  echo -e "${GREEN}All good!{$RC}"
else
  echo -e "${RED}Build failed... NixOS woo!! (nothing was committed)${RC}"
fi
