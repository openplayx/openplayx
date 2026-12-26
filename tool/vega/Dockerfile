# Builds the native libraries of the Vega OS app. Vega 2.0 has glibc 2.35 and
# libstdc++ 6.0.29, so newer distributions make libraries it cannot load.
FROM golang:1.26.12-bookworm AS go
FROM ubuntu:22.04 AS aarch64
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git unzip xz-utils build-essential cmake ninja-build \
    pkg-config autoconf automake libtool nasm python3 python3-pip patchelf file rsync gperf \
    libegl-dev libgles-dev \
    && rm -rf /var/lib/apt/lists/* \
    && pip3 install --no-cache-dir --only-binary :all: meson==1.9.1
COPY --from=go /usr/local/go /usr/local/go
ENV PATH=/usr/local/go/bin:$PATH

# Apps may link only Vega's public libraries, which exclude zlib, libstdc++ and
# libgcc_s; an app that loads another one is ended by the linker. Leave only
# static copies here, so everything takes those.
ADD --checksum=sha256:02dd159783677a749c04adbdd02b55b8a2bcc7e054f51b76b549199a916ad584 \
    https://github.com/madler/zlib/releases/download/v1.4/zlib-1.4.tar.gz /tmp/zlib.tar.gz
RUN tar -xzf /tmp/zlib.tar.gz -C /tmp && cd /tmp/zlib-1.4 \
    && CFLAGS='-O2 -fPIC' ./configure --static --prefix=/usr && make -j8 install \
    && rm -rf /tmp/zlib-1.4 \
    && gcc_dir="$(dirname "$(gcc -print-libgcc-file-name)")" \
    && rm "$gcc_dir/libstdc++.so" \
    && echo 'GROUP ( libstdc++.a libgcc_eh.a libgcc.a )' > "$gcc_dir/libgcc_s.so"

# Only the image needs root, not the builds. New volumes take over these owners.
RUN useradd --create-home build && install -d -o build -g build /work /home/build/go
USER build

# The same for 32-bit Fire TV sticks. Tools with the usual names build for ARMv7,
# so the packages' own Linux build scripts take this for a 32-bit machine.
# x265 asks for the build machine's CPU, which a cross compiler does not know.
# Test programs of the configure scripts run through Docker's QEMU.
FROM aarch64 AS armv7
USER root
RUN dpkg --add-architecture armhf && apt-get update && apt-get install -y --no-install-recommends \
    g++-arm-linux-gnueabihf libc6:armhf libegl-dev:armhf libgles-dev:armhf \
    && rm -rf /var/lib/apt/lists/* && mkdir -p /opt/armv7/bin \
    && for tool in ar as ld nm objcopy objdump ranlib readelf strip; do \
         ln -s "/usr/bin/arm-linux-gnueabihf-$tool" /opt/armv7/bin/; \
         mv "/opt/armv7/bin/arm-linux-gnueabihf-$tool" "/opt/armv7/bin/$tool"; done \
    && for names in gcc:gcc cc:gcc g++:g++ c++:g++; do \
         printf '#!/bin/sh\nfor a; do shift; [ "$a" = -mcpu=native ] || set -- "$@" "$a"; done\nexec /usr/bin/arm-linux-gnueabihf-%s -march=armv7-a -mfpu=neon -mfloat-abi=hard "$@"\n' \
           "${names#*:}" > "/opt/armv7/bin/${names%:*}"; done \
    && printf '#!/bin/sh\n/usr/bin/uname "$@" | sed s/aarch64/armv7l/g\n' > /opt/armv7/bin/uname \
    && printf '#!/bin/sh\n/usr/bin/pkg-config "$@" | sed s/aarch64-linux-gnu/arm-linux-gnueabihf/g\nexit "$(/usr/bin/pkg-config "$@" >/dev/null 2>&1; echo $?)"\n' \
         > /opt/armv7/bin/pkg-config \
    && chmod 755 /opt/armv7/bin/gcc /opt/armv7/bin/cc /opt/armv7/bin/g++ /opt/armv7/bin/c++ \
         /opt/armv7/bin/uname /opt/armv7/bin/pkg-config
ENV PATH=/opt/armv7/bin:$PATH GOOS=linux GOARCH=arm GOARM=7
RUN tar -xzf /tmp/zlib.tar.gz -C /tmp && cd /tmp/zlib-1.4 \
    && CFLAGS='-O2 -fPIC' ./configure --static --prefix=/usr --libdir=/usr/lib/arm-linux-gnueabihf && make -j8 install \
    && rm -rf /tmp/zlib-1.4 /usr/lib/libz.a /usr/lib/pkgconfig/zlib.pc \
    && gcc_dir="$(dirname "$(gcc -print-libgcc-file-name)")" \
    && rm "$gcc_dir/libstdc++.so" \
    && echo 'GROUP ( libstdc++.a libgcc_eh.a libgcc.a )' > "$gcc_dir/libgcc_s.so"
USER build
