---
name: Ebuild Review
description: Review, test, and trial-install madjic-overlay ebuilds in an isolated Gentoo stage3 Podman container
---

# Ebuild Review

Use this skill when asked to review, test, or trial-install an ebuild from this
repository. The goal is to test the working tree without changing the host
Portage installation.

## Safety and approval

- Never install or sync packages on the host. All Portage build and install
  operations must run in a disposable Podman container.
- Do not use `sudo`.
- Ask for confirmation before pulling the container image, syncing a
  repository, fetching sources, running a build, or installing a package. State
  the exact command and its network or filesystem effects.
- Mount host caches read-only by default. Use read-write cache mounts only after
  explicit confirmation because container builds can modify host files.
- Do not copy credentials, tokens, private keys, or other secrets from
  `/etc/portage` into the container. Do not print configuration values that may
  contain secrets.
- Do not commit or push changes unless the user explicitly requests it.

## Review workflow

1. Identify the target ebuild path or package atom and the requested mode:
   review, test, or trial install.
2. Read `AGENTS.md`, the ebuild, its `Manifest`, `metadata.xml` when present,
   related ebuilds, and the current `git diff` for context.
3. Review EAPI, inherited eclasses, license, keywords, `SRC_URI`, `RESTRICT`,
   `DEPEND`/`RDEPEND`/`BDEPEND`, `IUSE`, and all `src_*`/`pkg_*` functions.
   Check for unsafe downloads, unverified archives, missing dependencies, and
   AI-assisted changes that need special scrutiny.
4. Run read-only static checks available on the host. Do not run `ebuild` or
   `emerge` on the host, because they can execute ebuild code or change state.
5. Report concrete findings with file and line references before starting a
   container test. If the user only requested a review, stop here.

## Container contract

Use the helper at `scripts/ebuild-container.sh` relative to this skill. It uses
Podman and the `gentoo/stage3:latest` image by default. The image can be
overridden with `EBUILD_REVIEW_IMAGE`.

The helper must provide this isolation:

- Mount this repository directly at `/var/db/repos/madjic`, so uncommitted
  ebuild changes are tested. Keep the mount read-only unless the user explicitly
  approves otherwise.
- Use the host's `/var/db/repos/gentoo` read-only at the same path when it
  exists. Otherwise use a container-local Gentoo repository and sync it only
  after confirmation.
- Activate exactly two repositories in the container: the default `gentoo`
  repository and `madjic` (the `repo_name` in `profiles/repo_name`). Do not
  enable Guru, another overlay, or any host repository not in that list.
- Generate a temporary `repos.conf` containing only those repositories. Do not
  mount the host's complete `repos.conf`, since it can enable other repositories
  and contain credentials. Disable remote binary repositories with an empty
  container-local `binrepos.conf` and `--getbinpkg=n`.
- Start from the stage3 defaults and do not copy the host's complete
  `/etc/portage` into the container. After reviewing the host configuration,
  replicate only safe, non-sensitive settings manually or through explicit
  environment variables. Never mount the host configuration or copy credentials,
  executable hooks, backup files, or VCS metadata.
- Mount `/var/cache/distfiles` and `/var/cache/binpkg` at the same paths when the
  corresponding host directories exist. Default to read-only mounts. If a host
  directory does not exist, use a container-local directory instead; do not
  create a host directory implicitly.
- Keep build state, temporary files, and the installed package database inside
  the disposable container. Use a container-local `PORTAGE_DEPCACHEDIR` if a
  read-only repository mount would otherwise cause metadata-cache write
  failures.

## Test and trial-install workflow

1. Confirm the container command before execution. If the image is absent, ask
   before running `podman pull gentoo/stage3:latest`.
2. Start with the least invasive useful check, such as `ebuild <path> fetch`,
   followed by the relevant phases (`unpack`, `prepare`, `configure`,
   `compile`, and `test`). Install dependencies in the same container when a
   phase requires them.
3. For a trial installation, use
   `emerge --ask=n --verbose --oneshot --getbinpkg=n <atom>` inside the
   container. This resolves dependencies and installs into the container only.
   Do not use the host `emerge`.
4. Preserve the container logs and report the exact phases/commands run, exit
   statuses, and any remaining failures. Remove the disposable container after
   the run; do not remove user files or host caches.
5. Return a concise review result: findings, test evidence, and recommended
   next steps. Do not modify the ebuild unless the user asks for a fix.

## Helper usage

Run from the repository root:

```sh
# Inspect the planned command without executing it
.opencode/skills/ebuild-review/scripts/ebuild-container.sh \
  --dry-run dev-python/mcp/mcp-2.4.0.ebuild test

# Review/build phases after explicit approval
.opencode/skills/ebuild-review/scripts/ebuild-container.sh \
  --yes dev-python/mcp/mcp-2.4.0.ebuild test

# Trial-install a package and its dependencies after explicit approval
.opencode/skills/ebuild-review/scripts/ebuild-container.sh \
  --yes --emerge dev-python/mcp
```

The helper never pulls an image or syncs a repository implicitly. Use
`--pull` or `--sync-gentoo` only after explicit approval. Use `--cache-rw` only
after explicit approval for read-write host cache mounts. Actual execution
always requires `--yes`; use `--dry-run` first to inspect the planned command.
A dry run retains its generated working directory so the printed mount and script
paths remain valid; remove that temporary directory when it is no longer needed.
