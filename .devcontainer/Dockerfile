FROM fedora:latest

RUN dnf update -y && \
    dnf install -y @xfce-desktop-environment tigervnc-server novnc python3-websockify firefox git nano curl procps-ng sudo && \
    dnf clean all

RUN useradd -m -s /bin/bash -G wheel fedora && \
    echo "fedora:fedora" | chpasswd && \
    echo "fedora ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    mkdir -p /home/fedora/.vnc && \
    echo "fedora" | vncpasswd -f > /home/fedora/.vnc/passwd && \
    chmod 600 /home/fedora/.vnc/passwd && \
    chown -R fedora:fedora /home/fedora/.vnc

COPY start-desktop.sh /usr/local/bin/start-desktop.sh
RUN chmod +x /usr/local/bin/start-desktop.sh
