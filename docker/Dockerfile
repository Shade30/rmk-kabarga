FROM rust:1.96-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc-arm-none-eabi libnewlib-arm-none-eabi clang libclang-dev llvm \
    && rm -rf /var/lib/apt/lists/*

RUN rustup target add thumbv7em-none-eabihf \
    && rustup component add rust-src llvm-tools

RUN curl -L --proto '=https' --tlsv1.2 -sSf \
        https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash \
    && cargo binstall -y cargo-make rmkit flip-link cargo-binutils cargo-hex-to-uf2

WORKDIR /work
