FROM ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

# Install build dependencies and valgrind
RUN apt-get update && apt-get install -y \
    build-essential \
    libsystemd-dev \
    valgrind \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app
