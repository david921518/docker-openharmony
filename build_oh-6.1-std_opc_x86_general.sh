#!/bin/bash

# build OpenHarmony v6.1 Release for opc x86_general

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

#git config --global http.postBuffer 524288000
#git config --global http.maxRequestBuffer 100M
#git config --global http.version HTTP/1.1
#git config --global gc.auto 0

#git lfs install
git lfs install --skip-repo

#repo init -u https://gitcode.com/openharmony/manifest.git -b refs/tags/OpenHarmony-v6.1-Release --no-repo-verify --no-clone-bundle
#repo init -u https://gitcode.com/openharmony/manifest.git -b refs/tags/OpenHarmony-v6.1-Release --no-repo-verify --git-lfs --no-clone-bundle
repo init -u https://gitcode.com/ohos-porting-communities/manifest.git -b OpenHarmony-6.1-Release --no-repo-verify --no-clone-bundle

mkdir -p .repo/local_manifests
#cp -f manifest-oh-6.1/local_manifest.xml .repo/local_manifests/
cp -f manifest-oh-6.1/*.patch .repo/local_manifests/

#repo sync -c -j1 --force-sync
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags

repo forall -c 'git lfs pull'

# patch build/prebuilts_config.json
cd build/
patch -p1 < ../.repo/local_manifests/prebuilts_config_use_node_18.patch
cd ..


# download prebuilts
bash build/prebuilts_download.sh

#3) Apply all Patches
cd build/build_scripts/
patch -p1 < ../../.repo/local_manifests/build_tools_use_node_18.patch
cd ../../

#cd vendor/ohemu
#patch -p1 < ../../.repo/local_manifests/ohemu_drivers_peripheral_audio_vendor_alsa_path_not_supported.patch
#cd ../../

source build_oh-6.1-std_opc_x86_general_env

#./build.sh --product-name x86_general \
#  --deps-guard=false \
#  --gn-args runtime_core_enable_codegen=false \
#  --ccache \
#  --gn-args enable_notice_collection=false \
#  --disable-package-image \
#  --gn-args enable_lto_O0=true \
#  --gn-args skip_generate_module_list_file=true \
#  --disable-part-of-post-build output_part_rom_status \
#  --disable-part-of-post-build get_warning_list \
#  --disable-part-of-post-build compute_overlap_rate \
#  --gn-args load_test_config=false \
#  --gn-args use_thin_lto=false \
#  --keep-ninja-going \
#  --ninja-args=-j4 | tee b_$(date '+%Y%m%d_%H%M%S').log


#X86 general
./build.sh --product-name x86_general --ccache \
  --ninja-args=-j4 | tee b_$(date '+%Y%m%d_%H%M%S').log


#X86 qemu
#./build.sh --product-name x86_general --ccache --gn-args=is_qemu=true \
#  --ninja-args=-j4 | tee b_$(date '+%Y%m%d_%H%M%S').log


#cd out/x86_general/packages/phone/images
#./qemu_run.sh run --display vnc --background --accel kvm --runtime-root ~/oh_env/qemu00
#./qemu_run.sh status --instance 00
# 默认端口：hdc=5555、VNC=5921、GDB=1234

