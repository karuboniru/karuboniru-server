# Fedora IoT ostree/rpm-ostree treefiles

This is the repo for the ostree compose configs for Fedora IoT.

NVIDIA support is enabled by including `manifests/features/nvidia.yaml` in
`server.yaml`. Comment out or remove that include to disable the NVIDIA driver,
container toolkit, GPU monitoring, and in-image kernel module build. The feature
uses the repository definitions in `nvidia.repo`, `ctk.repo`, and `dummy.repo`.

## Image publishing

GitHub Actions publishes the same `zstd:chunked` image to
`ghcr.io/karuboniru/karuboniru-server` and `quay.io/karuboniru/karuboniru-server`
in parallel, using the branch name as the tag. Set the Actions variable
`QUAY_USER` and secret `QUAY_PASSWORD` to credentials with push access to
the Quay repository. GHCR uses the workflow's `GITHUB_TOKEN`.
