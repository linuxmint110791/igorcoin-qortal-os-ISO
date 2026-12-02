# IgorCoin–Qortal OS

A community remix project targeting Debian 13 (Trixie), with a Cinnamon desktop, a Wayland-first/Wayland-only desktop session target, and Qortal/QDN integration.

**Current status: engineering scaffold — not a bootable ISO yet.** The repository is being rebuilt on the `debian13-cinnamon-wayland` branch. Existing releases and the old `main` branch are intentionally preserved until a replacement image is built, boot-tested and verified.

## Design

- Base system: Debian 13 Trixie, using Debian repositories for the base OS.
- Desktop: Linux Mint Cinnamon components, with Cinnamon 6.8 as the intended source baseline.
- Display: Wayland session only in the shipped desktop configuration. Xorg desktop sessions are excluded. XWayland may be retained only as an application compatibility layer if required.
- Qortal: optional guided installation using the official Linux installation script.
- QDN: QDN name resolution and Qortal Core connection status in diagnostics/logs.
- Wallets: each person selects or creates their own Qortal wallet during first-run setup. No wallet password, seed phrase or private key is baked into the ISO or logged.
- Installer/boot: graphical installer and GRUB are planned.

## Important Cinnamon/Wayland constraint

Do not claim a pure Wayland Cinnamon image until the selected Linux Mint Cinnamon 6.8 source has been built and tested against Debian 13 libraries. Debian's stock Cinnamon packages may not provide the required Wayland session. The build must fail rather than silently fall back to X11.

## Qortal installation

The official convenience command requested for the guided installation is:

```bash
bash <(curl -fsSL https://link.qortal.dev/linux-script || wget -qO- https://link.qortal.dev/linux-script)
```

This executes remote code. The eventual graphical installer should clearly disclose that fact and obtain user consent before running it. Never place wallet secrets in build scripts, cloud build logs, or the ISO.

## Build status

The workflow in `.github/workflows/validate.yml` currently validates repository configuration only. It does not publish a fake or untested ISO. A real ISO build will be enabled after the Cinnamon Wayland source/build recipe and live installer are reproducible.

## Build principles

- Reproducible, reviewable source; no secrets in Git.
- Debian packages for the base system; Mint components only where deliberately selected.
- Users retain control of their Qortal identity and wallet.
- Keep old releases until the replacement passes boot, networking, graphics, installer and Qortal smoke tests.

## License

This repository's build scripts and original project documentation are provided under GPL-3.0-or-later unless a file states otherwise. Third-party components retain their own licenses and notices.