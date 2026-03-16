FROM debian:bookworm

ENV APISIX_VERSION=$APISIX_VERSION
ENV DEBIAN_VERSION=$DEBIAN_VERSION
ENV APP_DIR=$APP_DIR
ENV APP_NAME=$APP_NAME
ENV APP_VERSION=$APP_VERSION
ENV APP_TZ=$APP_TZ
ENV GITLAB_CORE_ID=$GITLAB_CORE_ID
ENV GITLAB_CORE=$GITLAB_CORE
ENV GITLAB_TOKEN_NAME=$GITLAB_TOKEN_NAME
ENV GITLAB_TOKEN=$GITLAB_TOKEN
ENV VAULT_TOKEN=$VAULT_TOKEN
ENV VAULT_URL=$VAULT_URL

WORKDIR /usr/local/apisix

COPY entrypoint /entrypoint.sh
COPY brotli /brotli.sh

RUN set -ex; \
    apt update && apt-get -y install --no-install-recommends wget gnupg ca-certificates curl && \
    wget -O - https://repos.apiseven.com/pubkey.gpg | apt-key add - && \
    echo "deb https://repos.apiseven.com/packages/debian ${DEBIAN_VERSION} main" > /etc/apt/sources.list.d/apisix.list && \
    apt update && apt install -y apisix=${APISIX_VERSION}-0 python3-venv python3-pip && apt-get purge -y --auto-remove && rm /usr/local/openresty/bin/etcdctl
RUN chmod +x /brotli.sh && cd / && ./brotli.sh && rm -rf /brotli.sh
RUN apt-get -y purge --auto-remove curl wget gnupg --allow-remove-essential
RUN python3 -m venv venv && venv/bin/python3 -m pip install --no-cache-dir $GITLAB_CORE tmsk_apisix \
    --index-url https://$GITLAB_TOKEN_NAME:$GITLAB_TOKEN@gitlab.com/api/v4/projects/$GITLAB_CORE_ID/packages/pypi/simple
RUN groupadd --system --gid 636 apisix  \
    && useradd --system --gid apisix --no-create-home --shell /usr/sbin/nologin --uid 636 apisix \
    && chown -R apisix:apisix /usr/local/apisix

USER apisix

RUN ln -sf /dev/stdout /usr/local/apisix/logs/access.log && ln -sf /dev/stderr /usr/local/apisix/logs/error.log

EXPOSE 9080 9443
ENTRYPOINT ["/entrypoint.sh"]
CMD ["docker-start"]
STOPSIGNAL SIGQUIT