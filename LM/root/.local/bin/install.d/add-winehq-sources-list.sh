#!/usr/bin/env bash
keyrings_d="/etc/apt/keyrings"
cmd="mkdir -pm755 $keyrings_d; ls -d $keyrings_d"
echo $cmd
eval $cmd
cmd="wget -O - https://dl.winehq.org/wine-builds/winehq.key | gpg --dearmor -o /etc/apt/keyrings/winehq-archive.key -"
echo $cmd
eval $cmd
cmd="wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/debian/dists/trixie/winehq-trixie.sources"
echo $cmd
eval $cmd

