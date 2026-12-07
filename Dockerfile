FROM debian:bookworm-slim@sha256:e67eeead736ff7bbe258ef088bff683635c561b1fcfefad0806c1df4ab49ce0e AS base
WORKDIR /bench

FROM base AS clang
RUN apt-get update && apt-get install -y --no-install-recommends clang-14 g++ \
    && rm -rf /var/lib/apt/lists/*
ENV PATH="/usr/lib/llvm-14/bin:${PATH}"

FROM base AS frama-c
RUN apt-get update && apt-get install -y --no-install-recommends frama-c-base gcc \
    && rm -rf /var/lib/apt/lists/*

FROM base AS ikos
ARG BUILD_JOBS=2
COPY .cache/ikos-3.5.tar.gz /tmp/ikos.tar.gz

RUN apt-get update && apt-get install -y --no-install-recommends \
    cmake gcc g++ make \
    clang-14 llvm-14 llvm-14-dev llvm-14-tools python3 python3-pygments \
    libboost-dev libboost-filesystem-dev libboost-thread-dev libboost-test-dev \
    libedit-dev libgmp-dev libsqlite3-dev libtbb-dev zlib1g-dev \
    && rm -rf /var/lib/apt/lists/* \
    && echo "bdaafd75caec646bd8f5be4555b6edf81a4373a2ea786e96f6364bc9ca1136c0  /tmp/ikos.tar.gz" | sha256sum -c - \
    && mkdir /tmp/ikos-src \
    && tar -xzf /tmp/ikos.tar.gz --strip-components=1 -C /tmp/ikos-src \
    && cmake -S /tmp/ikos-src -B /tmp/ikos-build \
        -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/opt/ikos \
        -DLLVM_CONFIG_EXECUTABLE=/usr/lib/llvm-14/bin/llvm-config \
        -DCLANG_EXECUTABLE=/usr/lib/llvm-14/bin/clang \
    && cmake --build /tmp/ikos-build --parallel "$BUILD_JOBS" \
    && cmake --install /tmp/ikos-build \
    && rm -rf /tmp/ikos.tar.gz /tmp/ikos-src /tmp/ikos-build

ENV PATH="/opt/ikos/bin:/usr/lib/llvm-14/bin:${PATH}"
