FROM golang:1.24.4-bullseye

ARG HOST_GID=1000
ARG HOST_UID=1000
ARG USERNAME=nonroot

ARG KERNEL_CONFIG_NAME

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y locales \
    && sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen \
    && locale-gen \
    && update-locale LANG=en_US.UTF-8

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

USER root

RUN groupadd -g ${HOST_GID} ${USERNAME} \
    && useradd -m -u ${HOST_UID} -g ${USERNAME} ${USERNAME}

RUN apt-get update && apt-get install -y \
    build-essential \
    ncurses-dev \
    libelf-dev \
    bison \
    flex \
    libssl-dev \
    bc \
    wget \
    xz-utils \
    cpio \
    git \
    && rm -rf /var/lib/apt/lists/*

ENV TOOLCHAIN_DIR="/opt/linaro-toolchain"

# Download the Linaro toolchain
#RUN wget https://releases.linaro.org/components/toolchain/binaries/latest-5/arm-linux-gnueabihf/gcc-linaro-5.5.0-2017.10-x86_64_arm-linux-gnueabihf.tar.xz -O /tmp/linaro-toolchain.tar.xz
RUN wget https://releases.linaro.org/components/toolchain/binaries/latest-5/arm-linux-gnueabi/gcc-linaro-5.5.0-2017.10-x86_64_arm-linux-gnueabi.tar.xz -O /tmp/linaro-toolchain.tar.xz
#RUN wget https://releases.linaro.org/components/toolchain/binaries/7.5-2019.12/arm-linux-gnueabi/gcc-linaro-7.5.0-2019.12-x86_64_arm-linux-gnueabi.tar.xz -O /tmp/linaro-toolchain.tar.xz

# Create the installation directory and extract the toolchain
RUN mkdir -p ${TOOLCHAIN_DIR} \
    && tar -xf /tmp/linaro-toolchain.tar.xz -C ${TOOLCHAIN_DIR} --strip-components=1 \
    && rm /tmp/linaro-toolchain.tar.xz

# Add the toolchain's bin directory to the PATH
ENV PATH="${TOOLCHAIN_DIR}/bin:${PATH}"

COPY scripts/compile.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/compile.sh

USER $USERNAME

WORKDIR /workspace

ENV WORKDIR_PATH="/workspace"
ENV KERNEL_CONFIG_NAME=${KERNEL_CONFIG_NAME}

ENTRYPOINT ["/usr/local/bin/compile.sh"]
