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
