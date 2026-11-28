#!/bin/bash

sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get install -y apt-utils
#sudo apt-get install -y python2
#sudo apt-get install -y python-is-python2
#sudo apt-get install -y python-is-python3
sudo apt-get install -y libncurses5
sudo apt-get install -y libtinfo5
sudo apt-get install -y git-lfs

#sudo nano /etc/java-8-openjdk/security/java.security

#git config --global user.email "david921518@qq.com"
#git config --global user.name "david921518"

#mkdir -p ~/bin
#curl https://storage.googleapis.com/git-repo-downloads/repo > ~/bin/repo
#chmod a+x ~/bin/repo
#sudo cp -af ~/bin/repo /usr/local/bin/

#export REPO_URL='https://mirrors.tuna.tsinghua.edu.cn/git/git-repo'
#export ALL_PROXY=http://127.0.0.1:7897/
#export ALL_PROXY=http://192.168.0.138:7897/

#git config --global url."https://mirrors.ustc.edu.cn/aosp/".insteadOf https://android.googlesource.com/
#git config --global url."https://gitclone.com/github.com/LineageOS/".insteadOf https://github.com/LineageOS/

#git config --global http.postBuffer 524288000
#git config --global http.maxRequestBuffer 100M
#git config --global http.version HTTP/1.1
#git config --global gc.auto 0

#git lfs install
git lfs install --skip-repo

repo init -u https://gitcode.com/openharmony/manifest.git -b refs/tags/OpenHarmony-v7.0-Release --no-repo-verify --no-clone-bundle
#repo init -u https://gitcode.com/openharmony/manifest.git -b refs/tags/OpenHarmony-v7.0-Release --no-repo-verify --git-lfs --no-clone-bundle

#mkdir -p .repo/local_manifests
#cp -f manifest-oh-7.0/local_manifest.xml .repo/local_manifests/

#repo sync -c -j1 --force-sync
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags

#3) Apply all Patches

source build_oh-std-qemu-x86_64_env

#./build.sh --product-name rk3568 --ccache | tee b_$(date '+%Y%m%d_%H%M%S').log
./build.sh --product-name x86_64_virt \
  --deps-guard=false \
  --gn-args runtime_core_enable_codegen=false \
  --ccache | tee b_$(date '+%Y%m%d_%H%M%S').log
