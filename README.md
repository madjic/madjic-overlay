# madjic-overlay

Personal Gentoo Portage overlay.

## Repository

- Primary repository: https://git.dilg.dev/madjic/gentoo-overlay.git
- GitHub mirror: https://github.com/madjic/madjic-overlay

The GitHub repository is only a mirror. Development and the canonical Git history live on the primary repository.

## Contents

This overlay currently contains a small set of packages and Portage sets.

### Packages

- `app-misc/deskcontrol` - software to control LINAK DeskLine CBD control box standing desks (source build)
- `app-misc/ferngeist-gateway` - self-hosted ACP gateway backend (source build)
- `app-misc/ferngeist-gateway-bin` - prebuilt Ferngeist Gateway backend
- `app-misc/filesystem-mcp` - MCP server for filesystem access (prebuilt binary)
- `app-misc/forgejo-mcp` - MCP server for Gitea and Forgejo (prebuilt binary)
- `app-misc/github-mcp` - GitHub's official MCP server (source build)
- `app-misc/homeassistant-mcp` - MCP server for Home Assistant (source build)
- `app-misc/mcp-config` - example MCP configuration for Pi
- `app-misc/openclaw-bin` - prebuilt OpenClaw desktop application and runtime
- `app-misc/pi-coding-agent-bin` - prebuilt Pi coding agent CLI and runtime (version 1.12.0)
- `app-misc/kitty-browser` - terminal web browser using the Kitty graphics protocol (prebuilt binary)
- `app-misc/led-name-badge-ls32` - upload tool for LED name badges with USB-HID interface (Python)
- `app-misc/usb2lin06-HID-in-linux-for-LINAK-Desk-Control-Cable` - userspace tools for controlling a LINAK desk via a USB2LIN06 HID cable
- `dev-python/agent-client-protocol` - Python implementation of Agent Client Protocol (ACP)
- `dev-python/eval-type-backport` - backport of `typing._eval_type`
- `dev-python/giturlparse` - Git URL parsing module
- `dev-python/httpx-sse` - SSE client support for HTTPX
- `dev-python/jsonpath-python` - JSONPath implementation for Python
- `dev-python/markdownify` - HTML to Markdown converter
- `dev-python/mcp` - Model Context Protocol SDK (version 2.4.0)
- `dev-python/mcp-types` - MCP type definitions (version 2.4.0)
- `dev-python/miniaudio` - Python bindings for the miniaudio library and its decoders
- `dev-python/mistralai` - Python client SDK for the Mistral AI API (version 3.14.0)
- `dev-python/mistralai-otel-observability` - OTLP-first Mistral AI observability SDK
- `dev-python/mistralai-vibe-harness` - Mistral Vibe harness runtime and bindings
- `dev-python/opentelemetry-exporter-otlp-proto-common` - OpenTelemetry OTLP protobuf encoding
- `dev-python/opentelemetry-exporter-http-transport` - HTTP transport for OpenTelemetry OTLP exporters
- `dev-python/opentelemetry-exporter-otlp-proto-http` - OpenTelemetry OTLP HTTP exporter
- `dev-python/opentelemetry-proto` - OpenTelemetry protobuf definitions
- `dev-python/pyjwt` - JSON Web Token implementation with optional cryptography support
- `dev-python/sounddevice` - Python PortAudio bindings
- `dev-python/sse-starlette` - SSE support for Starlette
- `dev-python/textual` - TUI framework
- `dev-python/textual-speedups` - speedups for Textual
- `dev-python/typing-inspection` - runtime typing introspection tools
- `dev-python/uuid-utils` - fast UUID implementation powered by Rust
- `dev-util/mistral-cli-bin` - official Mistral AI CLI for Mistral Studio (prebuilt binary, version 0.26.1)
- `dev-util/mistral-vibe` - minimal CLI coding agent by Mistral AI (source and prebuilt binary releases)
- `dev-util/opencode-bin` - prebuilt binary package for OpenCode 2.6.7
- `media-gfx/brother-scan4-bin` - Brother `brscan4` scanner driver (binary package)
- `mpv-plugin/mpv-handler` - protocol handler for opening media URLs with `mpv`
- `sys-cluster/kubesolo` - self-hosted single-node Kubernetes gateway (source build)
- `sys-cluster/kubesolo-bin` - prebuilt binary package for KubeSolo

### Sets

Custom Portage sets are available under `sets/`. Thematic sets include
`base`, `desktop`, `desktop-sway`, `dev`, `qt`, `multimedia`, `streaming`,
`virtualization`, `hardware`, `security`, `archiving`, `net`, and others.
The legacy `temp` and `knecht` sets are compatibility aliases; use the
thematic sets instead.

## Usage

Add the overlay with a Portage `repos.conf` entry, for example:

```ini
[madjic]
location = /var/db/repos/madjic
sync-type = git
sync-uri = https://git.dilg.dev/madjic/gentoo-overlay.git
auto-sync = yes
```

Then sync:

```sh
emaint sync -r madjic
```

## Ebuild review skill

The project skill `.opencode/skills/ebuild-review/SKILL.md` reviews, tests, and
trial-installs ebuilds in a disposable Gentoo stage3 Podman container without
changing the host Portage installation. Start with its dry-run helper command;
actual container execution requires `--yes` and explicit approval for image
pulls, repository syncs, builds, installations, or read-write host caches.

## Notes

- Ebuilds in this overlay are maintained for personal systems and may change without notice.
- Many ebuilds in this overlay were generated with AI assistance and should be reviewed before use.
- Binary packages (`*-bin`) install upstream-provided artifacts.
