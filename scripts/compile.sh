#!/bin/bash

git submodule update --init

export ARCH=arm
export CROSS_COMPILE=arm-linux-gnueabi-
export TARGET_CPU=bcm

cd ${WORKDIR_PATH}/linux
touch .scmversion # To prevent the scripts/setlocalversion to append the + to the end of the kernel local version
git apply ${WORKDIR_PATH}/patches/linux.patch # Patch multiple definition of 'yylloc' error
cp ${WORKDIR_PATH}/config/${KERNEL_CONFIG_NAME} .config
make ${TARGET_CPU}_olddefconfig
make modules_prepare

cd ${WORKDIR_PATH}/amneziawg-linux-kernel-module
git apply ${WORKDIR_PATH}/patches/amneziawg-linux-kernel-module.patch
make -C src KERNELDIR=${WORKDIR_PATH}/linux

export GOOS=linux
export GOARCH=arm

cd ${WORKDIR_PATH}/amneziawg-go
make

cd ${WORKDIR_PATH}/amneziawg-tools/src
make V=1 CC=${CROSS_COMPILE}gcc LD=${CROSS_COMPILE}ld

mkdir ${WORKDIR_PATH}/bin
cp ${WORKDIR_PATH}/amneziawg-linux-kernel-module/src/amneziawg.ko ${WORKDIR_PATH}/bin
cp ${WORKDIR_PATH}/amneziawg-go/amneziawg-go ${WORKDIR_PATH}/bin
cp ${WORKDIR_PATH}/amneziawg-tools/src/wg ${WORKDIR_PATH}/bin
cp ${WORKDIR_PATH}/amneziawg-tools/src/wg-quick/linux.bash ${WORKDIR_PATH}/bin/awg-quick
