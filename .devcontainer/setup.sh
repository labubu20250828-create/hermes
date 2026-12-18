#!/bin/bash
set -e
sudo apt-get update -qq && sudo apt-get install -y -qq ffmpeg fonts-noto-cjk python3-venv > /dev/null
pip install -q Pillow numpy
python3 -m venv ~/upscale-venv
~/upscale-venv/bin/pip install -q torch --index-url https://download.pytorch.org/whl/cpu
~/upscale-venv/bin/pip install -q opencv-python-headless numpy Pillow
mkdir -p upscale/weights assets
[ -f upscale/weights/RealESRGAN_x2plus.pth ] || curl -sL -o upscale/weights/RealESRGAN_x2plus.pth https://github.com/xinntao/RealESRGAN/releases/download/v0.2.1/RealESRGAN_x2plus.pth
echo setup-done
