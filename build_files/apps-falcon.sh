#!/bin/bash

set -ouex pipefail

### Install docker-ce and such

dnf5 -y config-manager addrepo --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
dnf5 -y install tuned tuned-ppd docker-ce docker-ce-cli containerd.io docker-buildx-plugin \
    docker-compose-plugin node-exporter wodim brasero tailscale gamescope

dnf5 -y copr enable ublue-os/packages
dnf5 -y config-manager setopt copr:copr.fedorainfracloud.org:ublue-os:packages.enabled=0
dnf5 -y --enablerepo copr:copr.fedorainfracloud.org:ublue-os:packages install ublue-brew

#bazzite already includes terra repo duh
#dnf5 -y config-manager addrepo --from-repofile=https://github.com/terrapkg/subatomic-repos/raw/main/terra.repo
dnf5 -y --enablerepo terra install --skip-unavailable asusctl

systemctl enable tailscaled.service

dnf5 -y copr enable scottames/ghostty
dnf5 -y install --skip-unavailable ghostty
