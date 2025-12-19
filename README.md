# Tor Proxy Toggle for SwiftBar

A simple SwiftBar plugin that allows you to enable/disable system-wide Tor proxy directly from your macOS menu bar. This tool provides an easy way to toggle Tor anonymity with a single click. Uses native "tor" package

## Features

- 🧅 One-click Tor proxy toggle from the menu bar
- 📊 Real-time status indicator (ON/OFF/Pending)
- 🔒 System-wide proxy configuration for all applications
- ⚡ Automatic Tor bootstrap monitoring
- 💻 Native macOS integration using SwiftBar

## Prerequisites

1. **Install Tor, Swiftbar:**
   ```bash
   brew install tor && brew install --cask swiftbar
   ```

## Installation

1. **Clone or download this repository:**
   ```bash
   git clone https://github.com/yourusername/torgate.git
   cd torgate
   ```

2. **Copy the plugin file to SwiftBar plugins directory:**
   ```bash
   cp tor-proxy.10s.sh ~/Library/Application\ Support/xbar/plugins/
   ```
   *Note: SwiftBar uses the same plugins directory as xbar*

3. **Enable the plugin in SwiftBar:**
   - Open SwiftBar
   - The plugin should appear in your menu bar automatically
   - If not, refresh plugins from SwiftBar preferences

## Usage

### First Time Setup
When you first enable Tor, macOS will prompt for your system password in Terminal to allow proxy configuration changes. This is a one-time authorization for each session. Mac requires elevated privilege to enable proxy via command line.

### Daily Use
- **Click the 🧅 icon** in your menu bar to toggle Tor on/off
- **🧅 ON** - Tor proxy is active and routing all traffic
- **🧅 OFF** - Tor proxy is disabled, direct connection
- **🧅 ⏳ ...** - Tor is starting up (wait for bootstrap to complete)

## How It Works

This plugin consists of two components:

1. **tor-proxy.10s.sh** - The SwiftBar plugin script that:
   - Displays current Tor status in the menu bar
   - Creates the helper script if needed
   - Provides clickable toggle interface

2. **tor-proxy-helper.sh** - The helper script that:
   - Starts/stops the Tor daemon
   - Configures macOS system proxy settings
   - Monitors Tor bootstrap completion
   - Requires sudo privileges for system configuration

## Configuration

The plugin is pre-configured for most users, but you can customize these variables in the scripts:

- **SERVICE**: Network interface (default: "Wi-Fi")
- **TOR_PATH**: Tor binary location (default: Homebrew path)
- **PROXY_HOST**: Proxy host (default: "127.0.0.1")
- **PROXY_PORT**: Proxy port (default: "9050")

To customize, edit the files in:
`~/Library/Application Support/xbar/plugins/`

## Security Notes

- **System Password Required**: Tor proxy configuration requires administrator privileges
- **All Traffic**: When enabled, ALL internet traffic routes through Tor
- **Local Services**: Some local services may not work correctly when Tor is enabled
- **DNS**: DNS queries are also routed through Tor for better privacy

## Troubleshooting

### Tor Won't Start
```bash
# Check if Tor is installed
which tor

# Verify Tor version
tor --version

# Check Tor service status
brew services list | grep tor
```

### Proxy Issues
```bash
# Check current proxy settings
networksetup -getsocksfirewallproxy "Wi-Fi"

# Reset proxy manually if needed
sudo networksetup -setsocksfirewallproxystate "Wi-Fi" off
```

### Plugin Not Showing
1. Ensure SwiftBar is running
2. Check that the script is executable: `chmod +x tor-proxy.10s.sh`
3. Refresh plugins from SwiftBar preferences
4. Check SwiftBar logs for errors

## Manual Control

You can also control Tor manually without SwiftBar:

```bash
# Toggle Tor proxy
./tor-proxy-helper.sh

# Check Tor process status
pgrep -x tor

# Check proxy status
networksetup -getsocksfirewallproxy "Wi-Fi"
```

## Compatibility

- **macOS**: 10.15+ (Catalina and later)
- **SwiftBar**: Latest version
- **Tor**: Latest stable version via Homebrew

## Contributing

Feel free to submit issues and enhancement requests!

## Alternatives
nipe - An engine to make Tor network your default gateway https://github.com/htrgouvea/nipe/. Uses perl.

## License

This project is open source. Use at your own risk and ensure compliance with your local laws regarding Tor usage.

---

**⚠️ Important**: This tool configures system-wide proxy settings. Be aware of your network security requirements and only use when needed.