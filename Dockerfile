FROM python:alpine

ARG VERSION
LABEL org.opencontainers.image.version=$VERSION
LABEL org.opencontainers.image.source=https://github.com/its-me/image.ansible
LABEL org.opencontainers.image.title="ansible"
LABEL org.opencontainers.image.description="ansible-core, the Ansible automation engine and command-line tools, without the community collections"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.authors="Sergey Kanafyev <sergeykanafyev@gmail.com>"

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore

RUN apk upgrade --no-cache \
 && apk add --no-cache git openssh-client

RUN pip install --no-cache-dir "ansible-core==${VERSION}"

RUN ansible --version

CMD ["ansible", "--version"]
