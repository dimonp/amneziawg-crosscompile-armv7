# AmneziaWG ARMv7 Build System

This repository provides a build system for compiling [AmneziaWG](https://github.com/amnezia-vpn/amneziawg) for ARMv7 architecture. AmneziaWG is a contemporary version of the WireGuard protocol that offers protection against detection by Deep Packet Inspection (DPI) systems while maintaining high performance.

## Table of Contents

- [AmneziaWG ARMv7 Build System](#amneziawg-armv7-build-system)
  - [Table of Contents](#table-of-contents)
  - [Overview](#overview)
  - [Prerequisites](#prerequisites)
  - [Building](#building)
  - [Configuration](#configuration)
  - [Directory Structure](#directory-structure)
  - [Troubleshooting](#troubleshooting)
    - [Clean Build](#clean-build)
    - [Common Issues](#common-issues)
  - [License](#license)

## Overview

This project provides a Docker-based build environment for compiling AmneziaWG components for ARMv7 architecture. It includes:

- AmneziaWG kernel module
- AmneziaWG userspace tools
- AmneziaWG Go implementation

## Prerequisites

- Docker
- Git

## Building

1. Clone this repository:
   ```bash
   git clone https://github.com/amnezia-vpn/amneziawg-armv7.git
   cd amneziawg-armv7
   ```

2. Initialize submodules:
   ```bash
   git submodule update --init
   ```

3. Build and run the Docker container:
   ```bash
   make
   ```

   Or build and run separately:
   ```bash
   make build
   make run
   ```

4. The compiled binaries will be available in the `bin/` directory.

## Configuration

The build system supports different kernel configurations. To specify a configuration:

```bash
make KERNEL_CONFIG_NAME=asuswrt
```

## Directory Structure

```
amneziawg-armv7/
├── Dockerfile              # Docker build environment
├── Makefile               # Main build file
├── README.md              # This file
├── PROPOSAL.md            # Refactoring proposal
├── config/                # Kernel configurations
├── patches/               # Patches for submodules
├── scripts/              # Build scripts
├── amneziawg-go/         # Go implementation (submodule)
├── amneziawg-linux-kernel-module/  # Kernel module (submodule)
└── amneziawg-tools/      # Userspace tools (submodule)
```

## Troubleshooting

### Clean Build

To clean the build environment:

```bash
make clean
```

### Common Issues

1. **Docker permission errors**: Ensure your user is in the docker group
2. **Submodule issues**: Run `git submodule update --init` to initialize submodules
3. **Missing dependencies**: Ensure Docker is installed and running

## License

This project is released under the [GPLv2](COPYING).