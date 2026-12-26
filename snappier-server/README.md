# Home Assistant Add-on: Snappier Server

**Version:** `1.5.9`  
**Runtime:** Snappier Server CLI (stable), latest release fetched at start (built-in fallback `v2.0.7-15`)

![Supports aarch64 Architecture][aarch64-shield]
![Supports amd64 Architecture][amd64-shield]

Self-hosted, lightweight Snappierer Server for Home Assistant.

## About

This repository provides Snappier Server as a Home Assistant add-on, allowing it to run continuously in the background without any complex setup.

**The Snappier IPTV App is required** to interact with the server and manage recordings, downloads, and schedules.

With the **Snappier IPTV App**, users can effortlessly schedule live TV recordings, save CatchupTV, and download movies or entire TV series from their IPTV provider. Snappier Server takes care of these requests in the background. Once a recording or download begins, Snappier IPTV itself can be closed — the server continues independently.

## Features

This add-on supports the full feature set of Snappier Server, including:

- 🎬 **Live TV Recording**: Record live streams and schedule future recordings
- 📺 **TV Series Management**: Automatic episode downloading and organization
- 🎞️ **Movie Downloads**: Download movies on demand
- 🔄 **Catch-up Recording**: Record previously aired content
- 🎛️ **FFmpeg Integration**: High-quality video processing and transcoding
- 🌐 **Web Interface**: Easy-to-use web-based management interface
- 🔗 **Home Assistant Integration**: Seamless integration with your Home Assistant setup
- 📡 **EPG Support**: Electronic Program Guide with configurable refresh intervals
- 🎯 **Comskip Integration**: Automatic commercial/reclame detection and skip support
- 🔁 **Xtream Proxy**: Works as a proxy for Xtream streams and playlists

## Installation

1. Add this repository to your Home Assistant add-on store:
   - Go to **Supervisor** > **Add-on Store** > **⋮** > **Repositories**
   - Add the repository URL: `https://github.com/toellbe/ssha`

2. Find the "Snappier Server" add-on (stable) and click **Install**

3. Configure the add-on (see Configuration section below)

4. Start the add-on

## Configuration

### Basic Configuration

```yaml
recordings_folder: "/share/snappier/recordings"
movies_folder: "/share/snappier/movies"
series_folder: "/share/snappier/series"
pvr_folder: "/share/snappier/pvr"
xtream_folder: "/config/snappier/SnappierServer/Xtream"
api_token: ""
timezone: "Europe/Berlin"
ssl_cert: "/ssl/fullchain.pem"
ssl_key: "/ssl/privkey.pem"
stream_auth_signed: true
```

### Advanced Configuration Options

| Option | Description | Default |
|--------|-------------|---------|
| `recordings_folder` | Path for recordings | `/share/snappier/recordings` |
| `movies_folder` | Path for movies | `/share/snappier/movies` |
| `series_folder` | Path for TV series | `/share/snappier/series` |
| `pvr_folder` | Path for PVR recordings | `/share/snappier/pvr` |
| `xtream_folder` | Path for Xtream data (private, persistent) | `/config/snappier/SnappierServer/Xtream` |
| `api_token` | Auto-filled generated API token (managed by add-on) | `""` |
| `timezone` | Timezone for scheduling | `Europe/Berlin` |
| `ssl_cert` | SSL certificate path (optional) | `/ssl/fullchain.pem` |
| `ssl_key` | SSL private key path (optional) | `/ssl/privkey.pem` |
| `stream_auth_signed` | Sets `stream_auth: "signed"` in Snappier's `config.json` (signed stream URLs); when off the key is removed | `true` |

### wireproxy

[wireproxy](https://github.com/windtf/wireproxy) v1.1.3 is bundled at `/usr/local/bin/wireproxy` so Snappier Server can use it for its own VPN setup. The add-on does not start or configure it.

### Automatic updates

On every start the add-on checks `https://snappierserver.app/latest.json` for the latest stable Snappier Server CLI. A newer release is downloaded once, verified against the publisher's minisign signature and cached in the add-on's `/data` folder (the two newest are kept). If the site is unreachable, the download or signature check fails, or the new binary does not run, the add-on uses the newest cached or the build-time CLI (`v2.0.7-15`) instead. Restart the add-on to pick up a new release.

### EPG Configuration

EPG is now configured entirely through the Snappier Server web dashboard (Settings → EPG) — no Home Assistant add-on options are required. See the [Snappier Server documentation](https://snappierserver.app/docs.html#epg) for details.

### HTTPS / SSL

- HTTPS is enabled only when both configured files exist:
    - `ssl_cert`
    - `ssl_key`
- If one of the fields is empty or a file is missing, the add-on runs on HTTP.
- Default prefilled paths match Home Assistant SSL mapping:
    - `/ssl/fullchain.pem`
    - `/ssl/privkey.pem`

## Usage

### Accessing the Web Interface

Once the add-on is running, you can access the Snappier Server web interface at:
- **External Access**: `http://[HOME_ASSISTANT_IP]:7429`
- **Home Assistant**: Use the "Open Web UI" button in the add-on interface

### Port Configuration

The add-on uses fixed internal ports for better reliability:
- **Snappier Server**: Internal port 8000 → External port 7429

External port mappings are handled automatically by Home Assistant.

### Storage

The add-on stores recordings and downloads in the `/share/snappier/` directory:
- **Recordings**: `/share/snappier/recordings/`
- **Movies**: `/share/snappier/movies/`
- **TV Series**: `/share/snappier/series/`
- **PVR**: `/share/snappier/pvr/`

The Snappier Server configuration file (`config.json`) and Xtream data (`SnappierServer/Xtream`) are persisted in the add-on's private config directory at `/config/snappier/` (via `addon_config`), so your settings (including credentials) and streaming data survive container restarts and updates and are not exposed in the shared `/share` folder.

These directories are accessible from other Home Assistant add-ons.

## Troubleshooting

### Add-on Won't Start
1. Check the add-on logs for error messages
2. Ensure your configuration is valid
3. Verify that the specified ports are not in use
4. Check that the storage directories exist and are writable

### Web Interface Not Accessible
1. Ensure the add-on is running
2. Check that port 7429 is not blocked by your firewall
3. Verify the add-on configuration

### Storage Issues
1. Ensure the `/share/` directory has sufficient space
2. Check write permissions to storage directories
3. Verify the configured storage paths exist

## Technical Details

### Architecture
- **Base Image**: Debian Linux for glibc compatibility
- **Snappier Server**: CLI binaries from `https://snappierserver.app/files/` (latest fetched at start, `v2.0.7-15` built in as fallback)
- **Video Processing**: FFmpeg integration
- **Multi-Architecture**: Support for amd64, aarch64

### Build Information
- Uses Snappier Server stable CLI binaries, latest fetched at start with `v2.0.7-15` as built-in fallback (not Docker wrapper)
- Simplified single-service architecture
- Fixed port mapping for stability
- Persistent storage integration

## Support

If you encounter a bug, have a feature request, or need help, feel free to [open an issue](https://github.com/toellbe/ssha/issues) on GitHub. Feedback and contributions are always welcome!

## Version History

See [CHANGELOG.md](./CHANGELOG.md) for all version changes.

## License

This project is licensed under the MIT License. See [LICENSE](./LICENSE) for details.

## Credits

- [Snappier Server](https://www.snappierserver.app/) by Sarah Bainbridge
- [Snappier IPTV](https://snappieriptv.app/) by Sarah Bainbridge
- Home Assistant add-on adaptation and integration
- Community feedback and contributions

---

## Repository Structure

```
ssha/
├── README.md                          # This file
├── repository.json                    # Repository configuration
└── snappier-server/                   # Snappier Server Add-on
    ├── config.yaml                    # Add-on configuration
    ├── Dockerfile                     # Container build instructions
    ├── README.md                      # Detailed add-on documentation
    ├── CHANGELOG.md                   # Version history
    ├── LICENSE                        # MIT License
    └── rootfs/                        # Container filesystem
        ├── etc/
        └── opt/
```

---

[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg