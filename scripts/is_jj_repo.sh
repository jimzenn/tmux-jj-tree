#!/bin/bash

# This script checks if a directory is a jujutsu repository.

path="$1"

if [ -z "$path" ]; then
  path="."
fi

if [ -d "$path" ]; then
  if jj status "$path" &> /dev/null; then
    exit 0
  else
    exit 1
  fi
else
  exit 1
fi
