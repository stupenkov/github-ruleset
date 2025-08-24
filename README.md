# 🚀 Github ruleset copier

## Prerequisites

* **GitHub CLI (`gh`)** must be installed and authenticated.

  * Install: [https://cli.github.com](https://cli.github.com)
  * Authenticate:

    ```bash
    gh auth login
    ```

* **`jq`** must be installed (used for JSON cleanup).

  * Ubuntu/Debian: `sudo apt install jq`
  * macOS (Homebrew): `brew install jq`

## How to use automation script

1. Make it executable:

   ```bash
   chmod +x copy-ruleset.sh
   ```

2. Run it (where 7554744 - ruleset id):

   ```bash
   ./copy-ruleset.sh stupenkov/dotnet-yc-webaot-template 7554744 stupenkov/NEW_REPO
   ```

3. Verify:

   ```bash
   gh api -H "Accept: application/vnd.github+json" /repos/stupenkov/NEW_REPO/rulesets
   ```

## Copy GitHub Rulesets Between Repositories (via CLI)

1. **Export the ruleset from the source repository**

   ```bash
   gh api \
     -H "Accept: application/vnd.github+json" \
     /repos/OWNER/SOURCE_REPO/rulesets/RULESET_ID \
     > ruleset.json
   ```

2. **Clean up the JSON**
   Remove the following fields (they are read-only and cannot be reused):

   * `id`
   * `node_id`
   * `source`, `source_type`
   * `created_at`, `updated_at`
   * `_links`

   Keep only configuration fields like `name`, `target`, `enforcement`, `conditions`, `rules`, `bypass_actors`, etc.

3. **Apply the ruleset to the target repository**

   ```bash
   gh api \
     --method POST \
     -H "Accept: application/vnd.github+json" \
     /repos/OWNER/TARGET_REPO/rulesets \
     --input ruleset.json
   ```

4. **Verify the result**

   ```bash
   gh api \
     -H "Accept: application/vnd.github+json" \
     /repos/OWNER/TARGET_REPO/rulesets
   ```
