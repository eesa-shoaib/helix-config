#!/bin/sh
cd "$(dirname "$0")" || exit 1
odinfmt -stdin | sed 's/[[:space:]]*$//'
