FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    git \
    ca-certificates \
    wget \
    tar \
    unzip \
    vim \
    libboost-all-dev \
    libdeal.ii-dev \
    && rm -rf /var/lib/apt/lists/*

# Build yaml-cpp from source
RUN git clone --branch yaml-cpp-0.6.3 --depth 1 https://github.com/jbeder/yaml-cpp.git /tmp/yaml-cpp && \
    cmake -S /tmp/yaml-cpp -B /tmp/yaml-cpp/build \
      -DCMAKE_BUILD_TYPE=Release \
      -DYAML_CPP_BUILD_TESTS=OFF && \
    cmake --build /tmp/yaml-cpp/build -j$(nproc) && \
    cmake --install /tmp/yaml-cpp/build && \
    rm -rf /tmp/yaml-cpp

ENV LD_LIBRARY_PATH="/usr/local/lib:${LD_LIBRARY_PATH}"

# Copy repository into the container
COPY . /cmake-exercise

RUN chmod +x /cmake-exercise/build_and_run.sh

# Start outside the repository
WORKDIR /

CMD ["/bin/bash"]


