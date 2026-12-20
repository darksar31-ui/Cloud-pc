#!/bin/bash
pkill -f Xvnc || true
pkill -f websockify || true
pkill -f xfce4 || true
rm -rf /tmp/.X1-lock /tmp/.X11-unix/X1

su - fedora -c "Xvnc :1 -geometry 1366x768 -depth 24 -rfbauth /home/fedora/.vnc/passwd -rfbport 5901 -SecurityTypes VncAuth &"
sleep 2
su - fedora -c "DISPLAY=:1 dbus-launch --exit-with-session startxfce4 &"
nohup websockify --web=/usr/share/novnc/ 6080 localhost:5901 >/tmp/novnc.log 2>&1 &
