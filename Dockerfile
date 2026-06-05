FROM koichiroiijima/python_base:latest

ARG IMAGE_NAME=marimo_base
ARG IMAGE_VERSION=0.1.0
ARG PYTHON_VERSION=3.14.5
ARG UV_VERSION=0.11.19
ARG NVM_VERSION=0.40.5
ARG NODE_VERSION=24.16.0
ARG USERNAME=appuser
ARG USER_ID=1000
ARG GROUP_ID=1000

LABEL \
    NAME=${IMAGE_NAME} \
    VERSION=${IMAGE_VERSION} \
    PYTHON_VERSION=${PYTHON_VERSION}

COPY requirements.txt /home/${USERNAME}/opt/requirements.txt

USER ${USERNAME}
ENV USERNAME=${USERNAME}
ENV PATH=/home/${USERNAME}/.nvm/versions/node/v${NODE_VERSION}/bin:${PATH}
WORKDIR /home/${USERNAME}/opt/
RUN set -ex \
    && \
    # Install nvm dependencies
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v${NVM_VERSION}/install.sh | bash \
    && \
    # Load nvm
    \. "$HOME/.nvm/nvm.sh" \
    && \
    # Download and install Node.js:
    nvm install ${NODE_VERSION} \
    && \
    node -v \
    || true \
    && \
    uv pip install -U -r requirements.txt \
    && \
    rm -rf ~/.cache/* \
    && \
    rm -rf ${UV_ROOT}/cache/*
    
EXPOSE 8888
CMD ["marimo edit"]
