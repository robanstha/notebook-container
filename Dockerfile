FROM python:3.14-slim

ARG NB_USER=jovyan
ARG NB_UID=1000
ARG NB_GID=1000

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1 \
    JUPYTER_PORT=9999 \
    JUPYTER_ROOT_DIR=/projects \
    JUPYTER_CMD=lab

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        build-essential \
        ca-certificates \
        curl \
        git \
        libldap2-dev \
        libsasl2-dev \
        tree \
        vim \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt
RUN pip install --upgrade pip \
    && pip install -r /tmp/requirements.txt \
    && rm /tmp/requirements.txt

RUN groupadd --gid "${NB_GID}" "${NB_USER}" \
    && useradd --uid "${NB_UID}" --gid "${NB_GID}" --create-home --shell /bin/bash "${NB_USER}" \
    && mkdir -p /projects \
    && chown "${NB_USER}:${NB_USER}" /projects

COPY --chown=${NB_USER}:${NB_USER} docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER ${NB_USER}
WORKDIR /projects
EXPOSE 9999

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
