# Mise

This sandbox ships [mise](https://mise.jdx.dev/), the tool version manager.

- **Where it is**: `/usr/local/bin/mise`.
- **What is installed**: every tool the workspace's `mise.toml` files request
  was installed when the sandbox was created, while the network was still open.
- **Shell integration**: mise is activated in every bash session, so the tools
  the current directory requests are on `PATH`.

## Notes

- The network is closed once the agent starts. `mise install` fails for a tool
  that is not installed yet. Ask the user to install it on the host, or to add
  the host it comes from to the network policy.
- `mise ls --current` shows what the current directory requests and whether
  it is installed. `mise ls --installed` shows what is there.
- The host's installations are reused when the mise data directory is
  reachable from the sandbox, for example when it lives inside the workspace.
- A tool that is missing after the sandbox started was not installed at
  create time; the log of the sandbox creation names the directory it failed
  in.
