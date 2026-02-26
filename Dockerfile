FROM centos:7.4.1708

LABEL MAINTAINER="Vinay Kumar Tiwari vinayxbox@gmail.com"

ARG QT_INSTALLER_URL="https://download.qt.io/official_releases/online_installers/qt-unified-linux-x64-online.run"
ARG QT_INSTALLER_SHA256

# Installing development tools and runtime dependencies.
RUN yum -y update \
&& yum group -y install "Development Tools" \
&& yum -y install centos-release-scl-rh \
&& yum -y --enablerepo=centos-sclo-rh-testing install devtoolset-7-gcc devtoolset-7-gcc-c++ \
&& scl enable devtoolset-7 bash \
&& yum -y install \
    botan \
    ca-certificates \
    clucene09-core \
    curl \
    epel-release \
    fontconfig \
    freetype \
    git \
    glx-utils \
    gstreamer-plugins-base \
    libX11 \
    libXext \
    libXfixes \
    libXi \
    libXrender \
    libxcb \
    libxkbcommon \
    libxslt \
    mesa-libGLES \
    mosquitto \
    qt-x11 \
    xcb-util-image \
    xcb-util-keysyms \
    xcb-util-renderutil \
    xcb-util-wm \
&& rm -rf /var/cache/yum \
&& curl --fail --location --proto '=https' --tlsv1.2 "$QT_INSTALLER_URL" --output /home/qt-unified-linux-x64-online.run \
&& test -n "$QT_INSTALLER_SHA256" \
&& echo "$QT_INSTALLER_SHA256  /home/qt-unified-linux-x64-online.run" | sha256sum -c - \
&& chmod 0755 /home/qt-unified-linux-x64-online.run \
&& useradd --create-home --shell /bin/bash qtdev \
&& chown qtdev:qtdev /home/qt-unified-linux-x64-online.run

USER qtdev
WORKDIR /home/qtdev
ENTRYPOINT ["/bin/bash"]
