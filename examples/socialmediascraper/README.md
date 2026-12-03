# SocialMediaScraper native Hermit package

AI-assisted original manifest for the existing Node stdio MCP adapter. [SocialMediaScraper](https://socialmediascraper.org/) · [API docs](https://socialmediascraper.org/docs/) · [20 scenario guides](https://github.com/aistudio12/socialmediascraper-mcp/blob/724ae6103d7f12b5212e3e60ad5399f2b64fd36e/docs/skills/index.md)

[Official PR824](https://github.com/cashapp/hermit-packages/pull/824) is received and pending/unmerged. This is not default-source index availability. The manifest supports only Linux amd64, verified with Ubuntu24.04/GNU userspace, and explicitly depends on the existing Hermit node-22.23.5 package. Node is not bundled into this adapter archive. The original code does not provide a fake CLI --version endpoint; use its real protocol check.

## Use the reviewed manifest before upstream merge

Clone this public verification branch. In a temporary project, configure its local manifest source; this is the same source form used in native verification:

```sh
git clone --branch verify-socialmediascraper-mcp https://github.com/shisan12323/hermit-packages.git
cd hermit-packages
manifest_source="file://$PWD"
mkdir -p ./socialmediascraper-demo
hermit init --sources="$manifest_source" ./socialmediascraper-demo
cd socialmediascraper-demo
. ./bin/activate-hermit
```

Hermit0.56.1 asks to acknowledge that this Linux package does not support darwin. On an authorized Linuxamd64 host, the following **actual tested native confirmation** retains the prompt/output in a regular file, because the unchanged release's confirmation code calls stdout Sync and a CI pipe returned EINVAL. It changes no Hermit code, claims no darwin support, and bypasses no identity/captcha/agreement:

```sh
printf 'y\n' | hermit install socialmediascraper-mcp-0.1.1 > hermit-install.log 2>&1
install_status=$?
cat hermit-install.log
test "$install_status" -eq 0
socialmediascraper-mcp-check
```

The check executes original18 MCP stdio assertions with synthetic local input, keyless and paid execution forced off. To use the server, run `socialmediascraper-mcp` in the activated environment and communicate over stdin/stdout; an MCP host can launch it there. GUI-host configuration has not been tested. Its four tools remain search_operations/inspect_operation/preview_request/execute_request. Synthetic search: `{"query":"instagram profile","limit":3}`. Inspect returned operations before providing required preview fields; previews are dated request metadata, not invented provider data.

```sh
hermit uninstall socialmediascraper-mcp-0.1.1
```

Native uninstall removes the environment's two tool binary links. Hermit may keep the download/extracted package cache; no complete-cache deletion is claimed. No global shell-profile edit or local host SDK install is required by these cloud tests.

## Source, price and evidence

This reuses the exact existing public dependency-complete archive, with only native Hermit-created relative POSIX launchers. No new release or SDK was created. Original archive0.1.1/serverInfo0.1.0/dated197 catalog, all13 source hashes, all8 production dependency versions/license texts and immutable shrinkwrap/package-lock equality remain intact. The MIT client is free; real provider data is separately paid/default-off and requires the operator's own account/key, prepaid access, explicit opt-in, current price review and positive process budget. This budget is not an account billing cap. No key, credits or real data are bundled.

[Actual native run47088509252](https://github.com/shisan12323/hermit-packages/actions/runs/47088509252), exact source f19d172cf42c3aab0078f2144e5ff270e38486e3, Hermit0.56.1/Ubuntu24.04amd64/managed Node22.23.5 passed full local source validation, native digest handling, install, original18 protocol assertions, native hermit test, installed source13/dependencies8/license/lock checks and environment uninstall. The artifact's1508-byte manifest equals the tested input. Same18 cases, not multiplied when called from another check. Exact v0.56.1 confirmation source blob5f58e48e8718ff719ed42b625b69844f05555390 was separately inspected; tool code was not patched.

Earlier runs47087405787/47087685574/47087983900 remain failures (absolute-shell validation, test-directory setup, stdout-sync confirmation). Darwin-amd64/darwin-arm64 warnings remain honest unsupported-platform notices. Original VFOX/HOMEBREW helper marker names do not mean those managers were installed. Hermit init bootstrapped its ordinary cloud-job bin/cache; HOME was not repurposed and no local runtime was installed. No provider/model/paid calls, other architectures, GUI-host or live current-provider contracts were tested. Upstream intake, merge/index publication, runtime verification and database storage are separate.
