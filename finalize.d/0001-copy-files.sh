#!/bin/bash

umask 022
cp -av --no-preserve=mode,ownership -- "$RPMOSTREE_WORKDIR/etc" ./usr/
