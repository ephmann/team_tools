FROM debian:bookworm

ENV PACKAGE_DIR='tmsk-tools_0.0.1-1_amd64'
ENV VERSION_CODENAME=""
ENV GITLAB_USER=$GITLAB_USER
ENV GITLAB_PASSWORD=$GITLAB_PASSWORD
ENV GITLAB_GROUP=$GITLAB_GROUP

COPY dind /usr/local/bin/dind
COPY entrypoint /usr/local/bin/


RUN chmod +x /usr/local/bin/entrypoint
RUN chmod +x /usr/local/bin/dind
RUN apt update && apt install -y --no-install-recommends iptables curl git jq gnupg2 software-properties-common \
    ca-certificates apt-transport-https python3-dev python3-venv

RUN update-alternatives --set iptables /usr/sbin/iptables-legacy
RUN update-alternatives --set ip6tables /usr/sbin/ip6tables-legacy

RUN install -m 0755 -d /etc/apt/keyrings
RUN curl -fsSL "https://download.docker.com/linux/debian/gpg" | gpg --dearmor -o "/etc/apt/keyrings/docker.gpg"
RUN chmod a+r "/etc/apt/keyrings/docker.gpg"
RUN echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable"  | tee "/etc/apt/sources.list.d/docker.list" > /dev/null

RUN apt update && apt install -y docker-ce

RUN mkdir -p ${PACKAGE_DIR}/usr/local/bin && mkdir -p ${PACKAGE_DIR}/usr/local/lib && mkdir -p ${PACKAGE_DIR}/DEBIAN
RUN echo 'Package: tmsk-infra\nVersion: 0.0.1\nArchitecture: amd64\nMaintainer: R.G.T. Code Werk\nDescription: R.G.T. Infra' > ${PACKAGE_DIR}/DEBIAN/control
RUN git clone https://${GITLAB_USER}:${GITLAB_PASSWORD}@gitlab.com/${GITLAB_GROUP}/tmsk_tools.git
RUN cp -r tmsk_tools/ ${PACKAGE_DIR}/usr/local/lib/
RUN cp tmsk_tools/tmsk ${PACKAGE_DIR}/usr/local/bin
RUN dpkg-deb --build --root-owner-group ${PACKAGE_DIR}
RUN dpkg -i ./tmsk-tools_0.0.1-1_amd64.deb

VOLUME /var/lib/docker
EXPOSE 2375
ENTRYPOINT ["/usr/local/bin/entrypoint"]