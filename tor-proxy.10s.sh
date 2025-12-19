#!/usr/bin/env bash

# <xbar.title>Tor Proxy Toggle</xbar.title>
# <xbar.version>v2.1</xbar.version>
# <xbar.author>You</xbar.author>
# <xbar.desc>Toggle system-wide Tor SOCKS proxy with status: ON / Pending / OFF</xbar.desc>
# <xbar.dependencies>tor,networksetup,stdbuf</xbar.dependencies>

# Configuration
SERVICE="Wi-Fi"                  # Change if your network service is different
TOR_PATH="/opt/homebrew/opt/tor/bin/tor"
PLUGIN_DIR="$(dirname "$0")"
HELPER_SCRIPT="$PLUGIN_DIR/tor-proxy-helper.sh"

# Create helper script silently if it doesn't exist
if [[ ! -f "$HELPER_SCRIPT" ]]; then
    cat > "$HELPER_SCRIPT" << 'EOF' >/dev/null 2>&1
#!/usr/bin/env bash
SERVICE="Wi-Fi"
TOR_PATH="/opt/homebrew/opt/tor/bin/tor"
PROXY_HOST="127.0.0.1"
PROXY_PORT="9050"

if networksetup -getsocksfirewallproxy "$SERVICE" | grep -q "Enabled: Yes"; then
    echo "Turning OFF Tor proxy..."
    sudo networksetup -setsocksfirewallproxystate "$SERVICE" off
    TOR_PID=$(pgrep -x tor)
    [[ -n "$TOR_PID" ]] && kill "$TOR_PID" && echo "Tor stopped."
else
    echo "Starting Tor — please wait for bootstrap..."
    echo "Live logs below. Enter sudo password if prompted."
    stdbuf -oL "$TOR_PATH" 2>&1 | while IFS= read -r line; do
        echo "$line"
        if echo "$line" | grep -q "Bootstrapped 100% (done): Done"; then
            echo "Tor ready! Enabling system proxy..."
            sudo networksetup -setsocksfirewallproxy "$SERVICE" 127.0.0.1 9050
            sudo networksetup -setsocksfirewallproxystate "$SERVICE" on
            echo "Proxy enabled. Tor running in background."
        fi
    done
fi
EOF
    chmod +x "$HELPER_SCRIPT" >/dev/null 2>&1
fi

# Detect current state
PROXY_ENABLED=$(networksetup -getsocksfirewallproxy "$SERVICE" | grep "Enabled: Yes")
TOR_RUNNING=$(pgrep -x tor > /dev/null && echo yes)

if [[ -n "$PROXY_ENABLED" && "$TOR_RUNNING" == "yes" ]]; then
    echo "| image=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"
    echo "---"
    echo "Tor Proxy ✅"
    echo "Click to turn OFF | bash='$HELPER_SCRIPT' terminal=true refresh=true"
elif [[ "$TOR_RUNNING" == "yes" ]]; then
    echo "🧅"
    echo "---"
    echo "Tor is starting..."
    echo "Wait for 100% bootstrap"
else
    echo "| image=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"
    echo "---"
    echo "Tor Proxy 🔴"
    echo "Click to turn ON | bash='$HELPER_SCRIPT' terminal=true refresh=true"
fi

echo "---"
echo "Refresh now | refresh=true"