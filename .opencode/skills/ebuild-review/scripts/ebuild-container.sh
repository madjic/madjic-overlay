#!/usr/bin/env bash
set -euo pipefail

usage() {
	cat <<'EOF'
Usage:
  ebuild-container.sh [options] <ebuild-file> <phase> [phase...]
  ebuild-container.sh [options] --emerge <atom>

Options:
  --yes          Authorize container execution, builds, and installations
  --dry-run      Print the planned command without running it
  --pull         Allow pulling a missing container image (requires --yes)
  --sync-gentoo  Sync a container-local Gentoo repository (requires --yes)
  --cache-rw     Mount existing host caches read-write (requires --yes)
  --with-deps    Install dependencies before ebuild phases (requires --yes)
  -h, --help     Show this help

The repository is mounted read-only at /var/db/repos/madjic. Existing host
caches are mounted read-only unless --cache-rw is explicitly supplied.
EOF
}

die() {
	printf 'Error: %s\n' "$*" >&2
	exit 2
}

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(git -C "$script_dir" rev-parse --show-toplevel)
repo_root=$(realpath -e "$repo_root")
image=${EBUILD_REVIEW_IMAGE:-gentoo/stage3:latest}
host_gentoo=/var/db/repos/gentoo
host_distfiles=/var/cache/distfiles
host_binpkg=/var/cache/binpkg

yes=0
dry_run=0
pull=0
sync_gentoo=0
cache_rw=0
with_deps=0
mode=ebuild
target=
phases=()

while (($#)); do
	case $1 in
		--yes)
			yes=1
			shift
			;;
		--dry-run)
			dry_run=1
			shift
			;;
		--pull)
			pull=1
			shift
			;;
		--sync-gentoo)
			sync_gentoo=1
			shift
			;;
		--cache-rw)
			cache_rw=1
			shift
			;;
		--with-deps)
			with_deps=1
			shift
			;;
		--emerge)
			mode=emerge
			shift
			(($#)) || die "--emerge requires a package atom"
			target=$1
			shift
			(($# == 0)) || die "unexpected arguments after package atom"
			break
			;;
		-h|--help)
			usage
			exit 0
			;;
		--)
			shift
			break
			;;
		-*)
			die "unknown option: $1"
			;;
		*)
			break
			;;
	esac
done

if [[ $mode == ebuild ]]; then
	(($# >= 2)) || die "an ebuild path and at least one phase are required"
	target=$1
	shift
	phases=("$@")
fi

if ((!yes && !dry_run)); then
	die "Refusing to execute a container without --yes; use --dry-run to inspect the command first"
fi

if ((!dry_run)); then
	command -v podman >/dev/null 2>&1 || die "podman is not available"
fi

if [[ $mode == ebuild ]]; then
	if [[ $target = /* ]]; then
		candidate=$target
	else
		candidate=$repo_root/$target
	fi
	ebuild_path=$(realpath -e -- "$candidate") || die "ebuild not found: $target"
	[[ -f $ebuild_path ]] || die "not a regular file: $ebuild_path"
	case $ebuild_path in
		"$repo_root"/*) ;;
		*) die "ebuild is outside the repository: $ebuild_path" ;;
	esac
	rel=${ebuild_path#"$repo_root"/}
	[[ $rel == *.ebuild ]] || die "not an ebuild file: $rel"
	container_target=/var/db/repos/madjic/$rel
	category=${rel%%/*}
	remainder=${rel#*/}
	package=${remainder%%/*}
	[[ -n $category && -n $package && $remainder == */* ]] || die "cannot determine package atom from $rel"
	atom=$category/$package
	for phase in "${phases[@]}"; do
		[[ $phase =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || die "invalid phase: $phase"
	done
else
	[[ $target == */* && $target != -* ]] || die "invalid package atom: $target"
	container_target=$target
	atom=$target
	((with_deps == 0)) || die "--with-deps is only valid with an ebuild path"
fi

host_gentoo_exists=0
[[ -d $host_gentoo ]] && host_gentoo_exists=1
if ((sync_gentoo && host_gentoo_exists)); then
	die "--sync-gentoo cannot be used with the read-only host Gentoo repository"
fi
if ((!host_gentoo_exists && !sync_gentoo)); then
	die "No host Gentoo repository found; re-run with --sync-gentoo after approval"
fi

workdir=
cleanup() {
	# A dry-run command references this directory; keep it for inspection.
	if ((!dry_run)) && [[ -n $workdir && -d $workdir ]]; then
		rm -rf -- "$workdir"
	fi
}
trap cleanup EXIT

mkdir -p /tmp/opencode
workdir=$(mktemp -d /tmp/opencode/ebuild-review.XXXXXX)

repos_file=$workdir/repos.conf
cat >"$repos_file" <<'EOF'
[DEFAULT]
main-repo = gentoo
auto-sync = no

[gentoo]
location = /var/db/repos/gentoo
sync-type = git
sync-uri = https://github.com/gentoo-mirror/gentoo.git
auto-sync = no
masters =

[madjic]
location = /var/db/repos/madjic
masters = gentoo
auto-sync = no
EOF

run_script=$workdir/run.sh
cat >"$run_script" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
sync=$1
mode=$2
target=$3
with_deps=$4
atom=$5
shift 5

mkdir -p /etc/portage /var/cache/distfiles /var/cache/binpkg /var/cache/edb/dep /var/tmp /var/db/repos
if [[ ! -d /var/db/repos/gentoo ]]; then
	mkdir -p /var/db/repos/gentoo
fi
# Keep the stage3 configuration. PORTAGE_REPOSITORIES below restricts
# repository discovery to the two generated entries.
export PORTAGE_REPOSITORIES="$(cat /host-review/repos.conf)"
export DISTDIR=/var/cache/distfiles
export PKGDIR=/var/cache/binpkg
export PORTAGE_TMPDIR=/var/tmp
export PORTAGE_DEPCACHEDIR=/var/cache/edb/dep
export PORTAGE_BINHOST=
# Do not inherit remote binary repositories from stage3 or the host.
cat >/etc/portage/binrepos.conf <<'CONF'
[DEFAULT]
# Remote binary package repositories are disabled for isolated reviews.
CONF

mapfile -t repos < <(portageq get_repos / | tr ' ' '\n' | sort)
if [[ ${#repos[@]} -ne 2 || ${repos[0]:-} != gentoo || ${repos[1]:-} != madjic ]]; then
	printf 'Unexpected repositories: %s\n' "${repos[*]:-}" >&2
	exit 1
fi

if [[ $sync == 1 ]]; then
	emaint sync -r gentoo
fi
if [[ $mode == ebuild && $with_deps == 1 ]]; then
	emerge --ask=n --verbose --oneshot --getbinpkg=n --onlydeps "$atom"
fi
if [[ $mode == emerge ]]; then
	emerge --ask=n --verbose --oneshot --getbinpkg=n "$target"
else
	ebuild "$target" "$@"
fi
EOF
bash -n "$run_script"

podman_cmd=(podman run --rm -i
	--volume "$repo_root:/var/db/repos/madjic:ro"
	--volume "$workdir:/host-review:ro"
)
if ((host_gentoo_exists)); then
	podman_cmd+=(--volume "$host_gentoo:/var/db/repos/gentoo:ro")
fi
if [[ -d $host_distfiles ]]; then
	cache_mode=ro
	((cache_rw)) && cache_mode=rw
	podman_cmd+=(--volume "$host_distfiles:/var/cache/distfiles:$cache_mode")
fi
if [[ -d $host_binpkg ]]; then
	cache_mode=ro
	((cache_rw)) && cache_mode=rw
	podman_cmd+=(--volume "$host_binpkg:/var/cache/binpkg:$cache_mode")
fi
podman_cmd+=(
	--env "DISTDIR=/var/cache/distfiles"
	--env "PKGDIR=/var/cache/binpkg"
	--env "PORTAGE_TMPDIR=/var/tmp"
	--env "PORTAGE_DEPCACHEDIR=/var/cache/edb/dep"
	"$image" /bin/bash /host-review/run.sh
	"$sync_gentoo" "$mode" "$container_target" "$with_deps" "$atom" "${phases[@]}"
)

if ((dry_run)); then
	printf 'Dry run; no container, image pull, sync, build, or install will be executed.\n'
	printf 'Image: %s\n' "$image"
	printf 'Working directory retained for inspection: %s\n' "$workdir"
	if ((pull)); then
		printf 'If the image is missing, planned pull: podman pull %q\n' "$image"
	fi
	printf 'Planned command:\n  '
	printf '%q ' "${podman_cmd[@]}"
	printf '\n'
	exit 0
fi

if ! podman image exists "$image"; then
	if ((pull)); then
		printf 'Pulling container image %s\n' "$image" >&2
		podman pull "$image"
	else
		die "Image $image is missing; re-run with --pull after approval"
	fi
fi

"${podman_cmd[@]}"
