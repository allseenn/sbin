export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
export PATH=$PATH:/usr/sbin:/usr/local/bin:/usr/local/sbin
export LESSCHARSET=utf-8
export PATH=/usr/lib/ccache:$PATH
if [ -d "/data/data/com.termux" ]; then
    export PATH="$PATH:$HOME/.local/bin:/data/data/com.termux/files/usr/sbin"
fi
