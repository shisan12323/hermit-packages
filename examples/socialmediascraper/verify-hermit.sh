#!/bin/bash
set -euo pipefail
root="$GITHUB_WORKSPACE"
mkdir -p "$RUNNER_TEMP/hermit-host"
curl --fail --silent --show-error --location --connect-timeout 15 --max-time 60 https://github.com/cashapp/hermit/releases/download/v0.56.1/hermit-linux-amd64.gz -o "$RUNNER_TEMP/hermit.gz"
echo "5415bac78172ac714957aa979b7149dd5174b2959c0b58ad59731befee02cc60  $RUNNER_TEMP/hermit.gz" | sha256sum -c
gzip -dc "$RUNNER_TEMP/hermit.gz" > "$RUNNER_TEMP/hermit-host/hermit"
chmod 755 "$RUNNER_TEMP/hermit-host/hermit"
export PATH="$RUNNER_TEMP/hermit-host:$PATH"
export HERMIT_SELF_UPDATE=false
export HERMIT_USER_CONFIG="$RUNNER_TEMP/hermit-user.hcl"
printf '%s\n' 'no-git = true' 'idea = false' > "$HERMIT_USER_CONFIG"
hermit version
hermit validate "file://$root"
hermit manifest add-digests "$root/socialmediascraper-mcp.hcl"
mkdir -p "$RUNNER_TEMP/hermit-project"
hermit init --sources="file://$root" "$RUNNER_TEMP/hermit-project"
cd "$RUNNER_TEMP/hermit-project"
source ./bin/activate-hermit
hermit version
# Ordinary compatibility confirmation: current Linuxamd64 is supported,
# darwin is deliberately unsupported. The unchanged CLI fsyncs stdout,
# so capture this interactive step to a regular file, then publish its log.
set +e
printf 'y\n' | hermit install socialmediascraper-mcp-0.1.1 > "$RUNNER_TEMP/hermit-install.log" 2>&1
install_status=$?
set -e
cat "$RUNNER_TEMP/hermit-install.log"
test "$install_status" -eq 0
node --version
node -e 'if(process.versions.node!=="22.23.5")process.exit(1)'
socialmediascraper-mcp-check
command_path=$(command -v socialmediascraper-mcp)
test -x "$command_path"
# Hermit info exposes native installed package metadata.
hermit info socialmediascraper-mcp-0.1.1
hermit test --no-check-sources socialmediascraper-mcp-0.1.1
# Locate only the package's fixed launcher under the ephemeral cloud Hermit cache.
app=$(find "$HOME/.cache/hermit/pkg" -type f -path '*socialmediascraper-mcp*/launcher.cjs' -print -quit)
test -n "$app"
node "$root/examples/socialmediascraper/verify-installed.cjs" "$(dirname "$app")" "$root/examples/socialmediascraper/original-hashes.json"
echo HERMIT_ACTUAL_VALIDATE_DIGEST_INSTALL_NODE22_MCP18_HASH13_DEPS8_LICENSE_LOCK_OK
hermit uninstall socialmediascraper-mcp-0.1.1
test ! -e "$RUNNER_TEMP/hermit-project/bin/socialmediascraper-mcp"
test ! -e "$RUNNER_TEMP/hermit-project/bin/socialmediascraper-mcp-check"
echo HERMIT_ACTUAL_ENV_UNINSTALL_OK
mkdir -p "$root/tested-manifest"
cp "$root/socialmediascraper-mcp.hcl" "$root/tested-manifest/"
