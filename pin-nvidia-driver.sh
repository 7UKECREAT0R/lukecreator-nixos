# !/usr/bin/env bash

# pins this driver version
v=615.78.08

# outputs all the hashes you need...
echo "sha256_64bit:       $(nix store prefetch-file --json "https://download.nvidia.com/XFree86/Linux-x86_64/$v/NVIDIA-Linux-x86_64-$v.run" | jq -r .hash)"
for pair in "openSha256:open-gpu-kernel-modules" "settingsSha256:nvidia-settings" "persistencedSha256:nvidia-persistenced"; do
  echo "${pair%%:*}: $(nix flake prefetch --json "github:NVIDIA/${pair#*:}/$v" | jq -r .hash)"
done

# ...to put in this format in graphics.nix:
#   hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
#     version = "${v}";
#     sha256_64bit = "sha256-...";
#     openSha256 = "sha256-...";
#     settingsSha256 = "sha256-...";
#     persistencedSha256 = "sha256-...";
#   };