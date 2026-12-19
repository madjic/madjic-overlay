# Repository Agent Instructions

This file contains repository-specific instructions for AI agents working in
this overlay.

## Scope

- This is a personal Gentoo Portage overlay.
- Primary repository: <https://git.dilg.dev/madjic/gentoo-overlay.git>
- GitHub is only a mirror: <https://github.com/madjic/madjic-overlay>

## Documentation

- Keep documentation in English.
- Keep `README.md` up to date when packages, sets, profiles, or repository
  structure change.
- Do not describe GitHub as the primary repository; it is only a mirror.

## Ebuilds

- Follow existing Gentoo/eclass conventions used in this repository.
- Keep changes minimal and consistent with the surrounding ebuilds.
- When an ebuild is created or substantially modified with AI assistance, add a
  short comment near the top of the ebuild noting the model, for example:

```sh
# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
```

## Commits

- Do not commit or push unless explicitly requested by the user.
- Use clear commit messages.
- When a commit was created with AI assistance, include the model in the commit
  message body or trailer, for example:

```text
Assisted-by: OpenCode Iceman Free (opencode/iceman-free)
```

- Only include files related to the requested task.
