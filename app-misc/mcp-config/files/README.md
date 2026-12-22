# MCP configuration example

Copy `mcp.json` to `~/.pi/agent/mcp.json` and adjust the paths and tokens.

Required environment variables:

- `GITHUB_PERSONAL_ACCESS_TOKEN`: GitHub personal access token
- `GITEA_TOKEN`: token for `https://git.dilg.dev`

The filesystem server allows access to `~/src` by default. Change that path to
the directory you want to expose.

Validate the configuration with:

```sh
pi mcp list
```
