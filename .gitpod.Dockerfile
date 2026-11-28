# Gitpod prebuild image for postmarketOS gtaxlwifi build
# This pre-installs all dependencies so workspace starts faster

FROM gitpod/workspace-full-vnc:latest

USER root

# Install all build dependencies in the base image
RUN apt-get update && apt-get install -y --no-install-recommends \
    git make gcc gcc-aarch64-linux-gnu g++-aarch64-linux-gnu \
    binutils-aarch64-linux-gnu device-tree-compiler cpio gzip \
    xz-utils mkbootimg python3 python3-pip qemu-user-binfmt \
    binfmt-support curl jq expect \
    && rm -rf /var/lib/apt/lists/*

# Install pmbootstrap globally (will be updated at runtime)
RUN git clone --depth 1 https://gitlab.postmarketos.org/postmarketOS/pmbootstrap.git /opt/pmbootstrap \
    && pip3 install --break-system-packages /opt/pmbootstrap \
    && rm -rf /opt/pmbootstrap

# Configure binfmt for qemu
RUN update-binfmts --enable qemu-aarch64

USER gitpod

# Set up working directory
WORKDIR /workspace

# Default command
CMD ["bash"]