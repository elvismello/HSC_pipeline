# FROM docker.io/lsstsqre/centos:7-stack-lsst_distrib-d_latest
# FROM docker.io/lsstsqre/centos:7-stack-lsst_distrib-v15_0
FROM docker.io/lsstsqre/centos:7-stack-lsst_distrib-w_2021_33


USER root

# Corrects CentOS 7 EOL
RUN sed -i 's|mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-*.repo && \
    sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' \
        /etc/yum.repos.d/CentOS-*.repo && \
    yum install -y libxcb libX11 libXext libXrender libXft \
                   mesa-libGL mesa-libGLU libgomp 
    # yum clean all

RUN yum install -y --skip-broken \
      gdbm \
      gdbm-libs \
      bzip2-libs \
      libX11 \
      libXau \
      libXft \
      libXrender \
      libcom_err \
      libcurl \
      expat \
      libffi \
      fontconfig \
      freetype \
      krb5-libs \
      openldap \
      xz-libs \
      ncurses-libs \
      nss \
      nss-util \
      nss-softokn-freebl \
      pcre \
      libpng \
      readline \
      cyrus-sasl-lib \
      libselinux \
      libssh2 \
      openssl-libs \
      libuuid \
      libxcb \
      zlib \
      nspr \
      tcl \
      tk \
      libidn \
      libnsl \
      libSM \
      libICE \
      libXext \
      libXt \
      libXpm \
      libXmu \
      libxcb \
      libXau \
      libXdmcp \
      libXinerama \
      libXrandr \
      libXcursor \
      libXcomposite \
      libXdamage \
      libXfixes \
      libXrender \
    #   libXss \
      libXScrnSaver \
      libXft \
      libXpm \
      libXaw \
      libXmu \
      libXtst \
      libXv


# USER lsst