FROM 84codes/crystal:1.8.1-alpine

# Install development dependencies
RUN apk add --no-cache \
    git \
    openssl \
    openssl-dev \
    ca-certificates \
    yaml-static \
    yaml-dev \
    curl \
    cmake \
    musl-dev \
    clang \
    clang-dev \
    alpine-sdk \
    dpkg \
    sqlite-dev \
    postgresql-dev \
    postgresql-client \
    redis \
    zsh \
    vim \
    nano \
    bash \
    sudo \
    shadow

# Create non-root user
ARG USERNAME=vscode
ARG USER_UID=1000
ARG USER_GID=$USER_UID

RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME -s /bin/zsh \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME

# Install Oh My Zsh for better terminal experience
USER $USERNAME
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# Set working directory
WORKDIR /workspace

# Switch back to root for any remaining setup
USER root

# Ensure proper permissions
RUN chown -R $USERNAME:$USERNAME /workspace

# Set the default user
USER $USERNAME

# Install Crystal language server (optional but recommended)
RUN git clone https://github.com/elbywan/crystalline /tmp/crystalline || true

CMD ["/bin/zsh"]
