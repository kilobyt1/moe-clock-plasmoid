FROM registry.fedoraproject.org/fedora:latest

RUN dnf install -y --setopt=install_weak_deps=False \
        plasma-sdk \
        qt6-qtwayland \
        qt6-qtsvg \
        qt6-qtimageformats \
        kf6-kirigami \
        kf6-kcmutils \
        liberation-sans-fonts \
    && dnf clean all

RUN dnf install -y --setopt=install_weak_deps=False \
        dbus-daemon \
        plasma-desktop \
    && dnf clean all

ENV XDG_RUNTIME_DIR=/tmp/xdg-runtime
RUN mkdir -p /tmp/xdg-runtime && chmod 700 /tmp/xdg-runtime

WORKDIR /plasmoid
CMD ["plasmoidviewer", "-a", "/plasmoid", "-f", "planar", "-s", "420x160"]
