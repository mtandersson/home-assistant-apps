# Home Assistant Supervisor apps

OpenAI MCP Tunnel uses the OpenAI tunnel client and Home Assistant's internal
Supervisor proxy to reach the Assist MCP endpoint. Enter the tunnel ID and the
restricted OpenAI runtime key in the installed app's configuration.

Publish this directory as the root of a repository that Supervisor can read, then
add the repository URL in the Home Assistant app store. The Git installation has
a different app ID from the local installation. Configure it before switching,
and stop the old instance before starting the new one on the same tunnel.

For each release, review the Dockerfile and wrapper and bump the version in
openai_mcp_tunnel/config.yaml. Enable automatic updates on the installed app
if desired. The upstream client stays pinned until a reviewed app release
changes the Dockerfile.

Dependabot checks Docker image tags and GitHub Actions weekly. When it opens a
Dockerfile update, add the app's version bump and changelog entry to the same PR.
CI checks the version bump, validates the shell script, and builds the image on
amd64. Review and merge the PR to publish the app version to Supervisor.
