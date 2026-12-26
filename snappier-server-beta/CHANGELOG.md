# Changelog

All notable changes to this project will be documented in this file.

## [1.4.12-beta.1] - 2026-12-26

### Changed
- Updated Snappier Server CLI to `v2.0.8-6` (amd64 + aarch64)

## [1.4.11-beta.1] - 2026-12-20

### Changed
- Removed deprecated `build.yaml`; base image and build args now live in the Dockerfile (fixes Supervisor warning)

## [1.4.10-beta.1] - 2026-12-20

### Changed
- Updated Snappier Server CLI to `v2.0.8-4` (amd64 + aarch64)

## [1.4.9-beta.1] - 2026-12-19

### Changed
- Updated Snappier Server CLI to `v2.0.8-3` (amd64 + aarch64)
- Rebuild pulls current Debian bookworm packages (ffmpeg, curl, jq, …); wireproxy `v1.1.3` is already the latest

## [1.4.8-beta.1] - 2026-12-13

### Added
- Bundled wireproxy `v1.1.3` at `/usr/local/bin/wireproxy` (amd64 + aarch64) for use by Snappier's own VPN setup

## [1.4.7-beta.1] - 2026-12-13

### Changed
- Updated Snappier Server CLI to `v2.0.7-14` (amd64 + aarch64)

## [1.4.6-beta.1] - 2026-12-07

### Changed
- Updated Snappier Server CLI to `v2.0.7-11` (amd64 + aarch64)

## [1.4.5-beta.1] - 2026-11-11

### Added
- `stream_auth_signed` add-on option (default `true`) — writes `stream_auth: "signed"` to `config.json` on every start; when off, the key is removed

### Removed
- `disable_tls_validation` add-on option — Snappier now supports this natively as a setting

## [1.4.4-beta.1] - 2026-11-11

### Added
- `disable_tls_validation` add-on option (default `false`) — sets `NODE_TLS_REJECT_UNAUTHORIZED=0` to work around `self-signed certificate` errors; use only if you understand the security implications

## [1.4.3-beta.1] - 2026-11-11

### Changed
- Updated Snappier Server CLI to `v2.0.6-23` (amd64 + aarch64)

## [1.4.2-beta.1] - 2026-11-01

### Changed
- Updated Snappier Server CLI to `v2.0.6-15` (amd64 + aarch64)

## [1.4.1-beta.1] - 2026-10-18

### Changed
- Updated Snappier Server CLI to `v2.0.5-8` (amd64 + aarch64)

## [1.4.0-beta.1] - 2026-10-11

### Removed
- `epg_url`, `epg_urls_json`, `epg_refresh_interval` and `epg_folder` Home Assistant add-on options — EPG sources, priorities and the refresh interval are now configured entirely through the Snappier Server web dashboard (Settings → EPG)
- `use_curl_to_download`, `download_speed_limit_mbs`, `enable_remux` and `enable_epg` Home Assistant add-on options — these are now managed entirely through the Snappier Server web dashboard (Settings → Server)

### Fixed
- Add-on startup failed with `libargtable2.so.0 cannot open shared object file: No such file or directory` because the bundled comskip binary couldn't find the argtable2 runtime library — `libargtable2-0` is now installed in the container image

## [1.3.4-beta.1] - 2026-10-03

### Changed
- Bumped Home Assistant beta add-on version to `1.3.4-beta.1`
- Updated Snappier Server CLI to `v2.0.5-1` (amd64 + aarch64)

## [1.3.3-beta.1] - 2026-09-22

### Changed
- Bumped Home Assistant beta add-on version to `1.3.3-beta.1`
- Updated Snappier Server CLI to `v2.0.2-7` (amd64 + aarch64)

## [1.3.1-beta.1] - 2026-09-22

### Changed
- Bumped Home Assistant beta add-on version to `1.3.1-beta.1`
- Updated Snappier Server CLI to `v2.0.2-4` (amd64 + aarch64)

## [1.3.0-beta.1] - 2026-09-21

### Changed
- Updated Snappier Server CLI to `v2.0.1-1` (amd64 + aarch64)

### Added
- `xtream_folder` config option to store Xtream data (`SnappierServer/Xtream`) in the persistent private config dir — defaults to `/config/snappier/SnappierServer/Xtream`

## [1.2.12-beta.1] - 2026-09-20

### Changed
- Updated Snappier Server CLI to `v2.0.0-2` (amd64 + aarch64)

### Fixed
- Config file (`config.json`) was stored inside the container (`/root/SnappierServer`) and lost on restart — it is now persisted privately at `/config/snappier/config.json` via the `--config` flag, keeping credentials out of the shared `/share` folder

## [1.2.11-beta.1] - 2026-08-02

### Changed
- Updated Snappier Server CLI to `v1.6.0-1` (amd64 + aarch64)

## [1.2.10-beta.1] - 2026-05-30

### Changed
- Updated Snappier Server CLI to beta `v1.5.6-2` (amd64 + aarch64)

## [1.2.9-beta.1] - 2026-05-19

### Changed
- Bumped Home Assistant beta add-on version to `1.2.9-beta.1`

## [1.2.8-beta.1] - 2026-05-16

### Changed
- Updated Snappier Server CLI to beta `v1.5.5-7` (amd64 + aarch64)

## [1.2.7-beta.1] - 2026-05-04

### Changed
- Updated Snappier Server CLI to beta `v1.5.4-2` (amd64 + aarch64)

## [1.2.6-beta.1] - 2026-04-27

### Changed
- Updated Snappier Server CLI to beta `v1.5.2-2` (amd64 + aarch64)

## [1.2.5-beta.1] - 2026-04-24

### Changed
- Updated Snappier Server CLI to beta `v1.5.2-1` (amd64 + aarch64)

## [1.2.4-beta.1] - 2026-03-29

### Added
- `config_folder` config option to set a custom path for the Snappier Server config file (default: `/share/snappier`) — passed to the binary as `--config <config_folder>/config.json`

### Fixed
- API token was not redacted from logs — `[Auth] Generated API token:` pattern is now correctly detected and replaced with `[REDACTED]`
- API token was never persisted to add-on settings due to the unmatched regex — `persist_api_token_option` is now correctly invoked

## [1.2.3-beta.1] - 2026-03-29

### Changed
- Working directory `/root/SnappierServer` is now used as `$HOME` — add-on no longer writes to `/data`
- Removed unused `/data/recordings`, `/data/movies`, `/data/series`, `/data/pvr` directories from container image

## [1.2.2-beta.1] - 2026-03-28

### Fixed
- EPG refresh interval was ignored and fell back to app default of 24h — `EPG_REFRESH_INTERVAL` is now correctly exported

## [1.2.1-beta.1] - 2026-03-28

### Fixed
- EPG refresh interval was ignored and fell back to app default of 24h — `EPG_REFRESH_INTERVAL` is now correctly exported
- Startup error "no such file or directory" for `/root/SnappierServer` — directory is now always created before `cd`
- API token no longer appears in logs — sensitive token output is redacted

### Added
- `epg_folder` config option to set a custom EPG cache path (default: empty)
- `epg_urls` config option (JSON array) replaces `epg_url` — supports multiple EPG sources
- Startup log now shows EPG enabled state and configured refresh interval

## [1.2.0-beta.1] - 2026-03-22

### Changed
- Split repository into two channels: stable and beta add-ons
- This add-on is now the dedicated beta channel
- Continued to use Snappier Server CLI beta binaries `v1.5.0ab`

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
