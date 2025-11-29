# AmneziaWG ARMv7 Build System
#
# This Makefile provides a build system for compiling AmneziaWG for ARMv7 architecture.
# It uses Docker to create a consistent build environment and compiles all necessary
# components including the kernel module, userspace tools, and Go implementation.
#
# Variables:
#   BUILD_CONTAINER_NAME - Name of the Docker build container (default: amneziawg-armv7-builder)
#   KERNEL_CONFIG_NAME   - Name of the kernel configuration file to use (default: empty)
#
# Targets:
#   all  - Build and run the container (default target)
#   build - Build the Docker container
#   run   - Run the Docker container
#   clean - Clean build artifacts and containers

CURRENT_DIR := $(shell pwd)
USER_UID := $(shell id -u)
USER_GID := $(shell id -g)
BUILD_CONTAINER_NAME ?= amneziawg-armv7-builder
KERNEL_CONFIG_NAME ?= config.asuswrt

all: build run

# Default target: build and run
# Build the Docker container with the build environment
build:
	docker build --build-arg HOST_UID=$(USER_UID) --build-arg HOST_GID=$(USER_GID) --build-arg KERNEL_CONFIG_NAME=$(KERNEL_CONFIG_NAME) -t $(BUILD_CONTAINER_NAME) .

# Run the Docker container to build AmneziaWG for ARMv7
run:
	docker run -v "$(CURRENT_DIR):/workspace" --name $(BUILD_CONTAINER_NAME) $(BUILD_CONTAINER_NAME)

# Clean build artifacts and containers
clean:
	-rm -r amneziawg-linux-kernel-module
	-rm -r amneziawg-tools
	-rm -r amneziawg-go
	-rm -r linux
	-rm -r bin
	-docker rm $(BUILD_CONTAINER_NAME)
	-docker rmi $(BUILD_CONTAINER_NAME)

.DEFAULT_GOAL: all
.PHONY: clean
