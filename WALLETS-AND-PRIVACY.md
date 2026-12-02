# Wallets, Qortal identities and privacy

IgorCoin–Qortal OS is a multi-user community image. It must not ship with the maintainer's wallet credentials or require users to use the maintainer's wallet.

On first run, each user should be able to:
1. Open the official Qortal application/Core setup.
2. Connect an existing wallet or create a new wallet using the official Qortal workflow.
3. Enter their own registered Qortal name, if they have one.
4. Choose their own public wallet address/profile for display.

The maintainer's public address may be documented as a donation address only with clear labelling. It must never be the default identity for every installation.

## Secret-handling rules

- Never ask for or collect a user's wallet password, seed phrase or private key in the OS installer.
- Never store wallet secrets in GitHub, source files, ISO build arguments, telemetry or logs.
- Do not log full wallet addresses by default.
- Logs may show QDN service events and the Qortal name only when the user has opted in.
- Keep each Linux user's Qortal data in that user's own home directory with restrictive permissions.
- Users must be able to skip Qortal setup and configure it later.

## Example diagnostic log

```text
[QDN] Name resolution: ready
[QDN] Qortal Core: connected
[QDN] Profile: configured
[QDN] Wallet: unlocked (status only; no secret material)
```

Never log passwords, seed phrases, private keys, authentication tokens or wallet files.
