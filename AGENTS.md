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

## Gitea issues
- Create a Gitea ticket for every activity, including documentation and
  repository maintenance tasks.
- Extend the ticket labels if needed to cover activity types not represented by
  the existing labels.
- Start and stop Gitea's issue stopwatch to track and record the time spent
  on each issue.
- Treat ticket dependencies as binding: resolve blocking dependencies before
  starting dependent work, and implement dependent tickets in the required order.

## Ebuilds

- Follow existing Gentoo/eclass conventions used in this repository.
- Keep changes minimal and consistent with the surrounding ebuilds.
- Before creating a new ebuild, check other branches for an existing ebuild of
  the same package. If one exists, assess whether it makes sense to build on it
  and record the findings in the Gitea ticket.
- When an ebuild is created or substantially modified with AI assistance, add a
  short comment near the top of the ebuild noting the model, for example:

```sh
# AI-assisted: OpenCode Iceman Free (opencode/iceman-free)
```

## Commits

- Do not commit or push unless explicitly requested by the user.
- Never commit directly to `master`.
- Create a branch named after the ebuild that was created or modified, using the
  full package path, for example `dev-util/mistral-vibe` or `dev-python/mcp`.
  If several ebuilds are changed, use the primary ebuild for the branch name and
  list the other packages in the commit message or merge request.
- Push the branch to `gitea` and create a merge request from that branch to
  `master` after pushing.
- Include `Closes #<issue>`, `Fixes #<issue>`, or `Resolves #<issue>` in the
  merge request description for each resolved ticket so Gitea closes it
  automatically; `Refs #<issue>` does not close tickets.
- Use clear commit messages.
- When a commit was created with AI assistance, include the model in the commit
  message body or trailer, for example:

```text
Assisted-by: OpenCode Iceman Free (opencode/iceman-free)
```

- Only include files related to the requested task.
