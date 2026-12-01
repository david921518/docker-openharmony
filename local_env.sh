#!/bin/bash


export DEBIAN_FRONTEND=noninteractive && \
sudo apt-get update && \
sudo apt-get install -y apt-utils

sudo apt-get upgrade -y
#sudo apt-get install -y python3
#sudo apt-get install -y python-is-python3
sudo apt-get install -y git-lfs

git config --global user.email "david921518@qq.com"
git config --global user.name "david921518"

unset REPO_URL
unset ALL_PROXY
#export ALL_PROXY=http://127.0.0.1:7897/
#export ALL_PROXY=http://192.168.0.138:7897/

git config --global http.postBuffer 524288000
git config --global http.maxRequestBuffer 100M
git config --global http.version HTTP/1.1
git config --global gc.auto 0

#git lfs install
#git lfs install --skip-repo

#export PATH="/home/tools/llvm/bin:/home/tools/ninja:/home/tools/node-v18.17.1-linux-x64/bin:/home/tools/gn:/home/tools/jdk21/jdk-21.0.2/bin:/home/openharmony/.local/bin:/usr/local/bin:${PATH}"
#export SETUPTOOLS_SCM_PRETEND_VERSION=0.35.0

