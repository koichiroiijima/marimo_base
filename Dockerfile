FROM koichiroiijima/python_base:latest

ARG IMAGE_NAME=marimo_base
ARG IMAGE_VERSION=0.1.0
ARG PYTHON_VERSION=3.14.0
ARG UV_VERSION=0.9.13
ARG USERNAME=appuser
ARG USER_ID=1000
ARG GROUP_ID=1000

LABEL \
    NAME=${IMAGE_NAME} \
    VERSION=${IMAGE_VERSION} \
    PYTHON_VERSION=${PYTHON_VERSION}

COPY requirements.txt /home/${USERNAME}/opt/requirements.txt

USER ${USERNAME}
WORKDIR /home/${USERNAME}/opt/
RUN set -ex \
    && \
    uv pip install -U -r requirements.txt \
    && \
    rm -rf ~/.cache/* \
    && \
    rm -rf ${UV_ROOT}/cache/*

CMD ["marimo edit"]
