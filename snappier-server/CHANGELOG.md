# Changelog

All notable changes to this project will be documented in this file.

## [1.5.9] - 2026-12-26

### Added
- Stable now fetches the latest Snappier Server CLI at every start (from `snappierserver.app/latest.json`, minisign-verified, cached in `/data`); the CLI bundled at build time is the fallback if the site is unreachable or the download fails

## [1.5.8] - 2026-12-20

### Changed
- Removed deprecated `build.yaml`; base image and build args now live in the Dockerfile (fixes Supervisor warning)

## [1.5.7] - 2026-12-19

### Changed
- Updated Snappier Server CLI to `v2.0.7-15` (amd64 + aarch64)
- Rebuild pulls current Debian bookworm packages (ffmpeg, curl, jq, …); wireproxy `v1.1.3` is already the latest

## [1.5.6] - 2026-12-13

### Added
- Bundled wireproxy `v1.1.3` at `/usr/local/bin/wireproxy` (amd64 + aarch64) for use by Snappier's own VPN setup

## [1.5.5] - 2026-12-13

### Changed
- Re-release with Snappier Server CLI `v2.0.6-24` (amd64 + aarch64)

## [1.5.4] - 2026-12-07

### Changed
- Updated Snappier Server CLI to `v2.0.6-24` (amd64 + aarch64)

## [1.5.3] - 2026-11-11

### Added
- `stream_auth_signed` add-on option (default `true`) — writes `stream_auth: "signed"` to `config.json` on every start; when off, the key is removed

## [1.5.2] - 2026-11-11

### Changed
- Updated Snappier Server CLI to `v2.0.6-17` (amd64 + aarch64)

## [1.5.1] - 2026-11-01

### Changed
- Updated Snappier Server CLI to `v2.0.5-9` (amd64 + aarch64)

## [1.5.0] - 2026-10-11

### Removed
- `epg_url`, `epg_urls_json`, `epg_refresh_interval` and `epg_folder` Home Assistant add-on options — EPG sources, priorities and the refresh interval are now configured entirely through the Snappier Server web dashboard (Settings → EPG)
- `use_curl_to_download`, `download_speed_limit_mbs`, `enable_remux` and `enable_epg` Home Assistant add-on options — these are now managed entirely through the Snappier Server web dashboard (Settings → Server)

### Fixed
- Add-on startup failed with `libargtable2.so.0 cannot open shared object file: No such file or directory` because the bundled comskip binary couldn't find the argtable2 runtime library — `libargtable2-0` is now installed in the container image

## [1.4.1] - 2026-10-03

### Changed
- Updated Snappier Server CLI to `v2.0.4-9` (amd64 + aarch64)

## [1.4.0] - 2026-09-21

### Changed
- Updated Snappier Server CLI to `v2.0.1-1` (amd64 + aarch64)

### Added
- `xtream_folder` config option to store Xtream data (`SnappierServer/Xtream`) in the persistent private config dir — defaults to `/config/snappier/SnappierServer/Xtream`

## [1.3.5] - 2026-09-20

### Changed
- Updated Snappier Server CLI to `v2.0.0-2` (amd64 + aarch64)

### Fixed
- Config file (`config.json`) was stored inside the container (`/root/SnappierServer`) and lost on restart — it is now persisted privately at `/config/snappier/config.json` via the `--config` flag, keeping credentials out of the shared `/share` folder

## [1.3.4] - 2026-08-02

### Changed
- Updated Snappier Server CLI to `v1.6.0-1` (amd64 + aarch64)

## [1.3.3] - 2026-05-30

### Changed
- Updated Snappier Server CLI to stable `v1.5.5-7` (amd64 + aarch64)

## [1.3.2] - 2026-05-04

### Changed
- Updated Snappier Server CLI to stable `v1.5.4-1` (amd64 + aarch64)

## [1.3.1] - 2026-04-20

### Changed
- Updated Snappier Server CLI to stable `v1.5.1-1` (amd64 + aarch64)

## [1.3.0] - 2026-04-16

### Changed
- Updated Snappier Server CLI to stable `v1.5.0`

### Added
- `epg_urls_json` config option to define multiple EPG sources as a JSON array
- API token is now auto-generated on first start if not configured, and persisted to add-on settings
- Fresh `config.json` with API token is written to `/root/SnappierServer/SnappierServer/config.json` on every startup
- `EPG_URLS` environment variable is now exported when `epg_urls_json` is set
- `epg_folder` and `epg_urls_json` are now included in the persisted add-on settings payload

## [1.2.3] - 2026-03-29

### Changed
- Working directory `/root/SnappierServer` is now used as `$HOME` — add-on no longer writes to `/data`
- Removed unused `/data/recordings`, `/data/movies`, `/data/series`, `/data/pvr` directories from container image

## [1.2.2] - 2026-03-28

### Fixed
- EPG refresh interval was ignored and fell back to app default of 24h — `EPG_REFRESH_INTERVAL` is now correctly exported

## [1.2.1] - 2026-03-28

### Fixed
- EPG refresh interval was ignored and fell back to app default of 24h — `EPG_REFRESH_INTERVAL` is now correctly exported
- Startup error "no such file or directory" for `/root/SnappierServer` — directory is now always created before `cd`
- API token no longer appears in logs — sensitive token output is redacted

### Added
- `epg_folder` config option to set a custom EPG cache path (default: empty)
- Startup log now shows EPG enabled state and configured refresh interval

## [1.2.0] - 2026-03-22

### Changed
- Split repository into two channels: stable and beta add-ons
- Switched this add-on to stable Snappier Server CLI binaries `v1.3.4`

## [1.1.2] - 2026-03-22

### Changed
- Updated Snappier Server CLI beta binaries to `v1.5.0ab`

## [1.1.1] - 2026-03-16

### Changed
- Updated Snappier Server CLI beta binaries to `v1.5.0a2`

## [1.1.0] - 2026-03-16

### Initial Release
- Initial public release of the Home Assistant add-on package
- Uses Snappier Server CLI beta binaries `v1.5.0z` from `snappierserver.app`
- Multi-architecture support: `amd64`, `aarch64`
- Configurable storage paths for recordings, movies, series, and PVR
- EPG support with configurable URL and refresh interval
- Optional SSL certificate and key path configuration (`ssl_cert`, `ssl_key`)
- If SSL cert/key paths are empty or files are missing, startup falls back to HTTP