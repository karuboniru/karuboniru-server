# Fedora IoT ostree/rpm-ostree treefiles

This is the repo for the ostree compose configs for Fedora IoT.

NVIDIA support is enabled by including `manifests/features/nvidia.yaml` in
`server.yaml`. Comment out or remove that include to disable the NVIDIA driver,
container toolkit, GPU monitoring, and in-image kernel module build. The feature
uses the repository definitions in `nvidia.repo`, `ctk.repo`, and `dummy.repo`.

## Image publishing

GitHub Actions publishes the `zstd:chunked` image to
`quay.io/karuboniru/karuboniru-server`, using the branch name as the tag. The
existing Quay image is also the reference used to detect changes and seed
incremental builds. Set the Actions variable `QUAY_USER` and secret
`QUAY_PASSWORD` to credentials with push access to the Quay repository.
