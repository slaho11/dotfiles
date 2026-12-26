# dotfiles

Public GitHub repository.
**Assume anything committed is permanent and world-readable** — even if deleted later, it lives in history, forks, and caches.
Nothing sensitive belongs here. When in doubt, don't commit. If unsure, stop and ask.

## Before every commit

### 1. Run gitleaks

```bash
gitleaks git --pre-commit --staged --redact --verbose
```

- **Not installed?** Stop. Do not commit.
- **Findings?** Stop. Do not commit and investigate.
- **Unsure if real or placeholder?** Stop and ask.

### 2. Review the staged diff

```bash
git diff --staged
```

Block the commit if it introduces any of the following.

#### Secrets
Anything that grants access: keys, tokens, passwords, credentials, connection
strings, `.env` contents, private keys, session cookies, signed URLs, shell
history.

#### PII
Anything that identifies a real person beyond the git author: contact details,
government IDs, financial/medical info, location data.

#### Unsafe operational details
Anything that reveals internal infrastructure: internal hostnames, private IPs,
VPN/SSH configs, internal URLs, company/project names, cloud account IDs,
CI/CD secrets.

#### Machine-specific bloat
Caches, logs, OS metadata, editor state, build artifacts, backups, local overrides,
lock files referencing private registries.

#### Other red flags
- Symlinks pointing outside the repo
- Hardcoded home paths (`/Users/<name>`, `/home/<name>`, `C:\Users\<name>`)
- Binary files

## If a secret was already committed

Repo is public, treat it as fully compromised — forks and caches may retain the value.

1. **Rotate the secret immediately.**
2. Remove from history (`git filter-repo`, BFG Repo-Cleaner).
3. Force-push (confirm with the user first).
4. Notify user.
