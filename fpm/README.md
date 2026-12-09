# Floatplane OpenBao image

This fork stays synchronized with `openbao/openbao:main` and builds a derivative
image at `ghcr.io/fpm-git/openbao` containing the binaries in [`../plugins`](../plugins).

## Add or replace plugins

Copy only executable plugin binaries into `plugins/`, then regenerate the
checked-in checksum manifest:

```sh
cd plugins
find . -maxdepth 1 -type f ! -name SHA256SUMS -exec sha256sum {} + |
  sed 's#  \./#  #' |
  sort -k2 > SHA256SUMS
cd ..
bash fpm/verify-plugins.sh
```

Commit the plugin binaries and manifest together. Do not commit credentials,
configuration, plugin catalogs, or OpenBao secrets.

## Image tags

Every successful build publishes:

- `ghcr.io/fpm-git/openbao:<openbao-version>` — current build for that
  OpenBao version
- `ghcr.io/fpm-git/openbao:<openbao-version>-<git-sha>` — immutable source tag
- `ghcr.io/fpm-git/openbao:latest` — latest stable upstream build

Production deployments should pin the digest shown in the build summary.
Images are signed with Cosign and include an SPDX SBOM artifact.

## Automation

`.github/workflows/fpm-openbao.yml`:

1. Verifies every plugin against `plugins/SHA256SUMS`.
2. Builds and smoke-tests the derivative image.
3. Publishes linux/amd64 and linux/arm64 images to GHCR.
4. Generates an SBOM, signs the digest with keyless Cosign, and verifies it.

The scheduled run first merges `openbao/openbao:main` into this fork without
overwriting Floatplane-specific files, then builds from the latest stable
upstream release.
