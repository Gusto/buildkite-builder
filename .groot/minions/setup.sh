#!/usr/bin/env bash
# Sourced by groot's `run-repo-setup` in the `deps` sandbox, where network egress is allowlisted.

mise trust || return 1
# mise.toml pins Ruby; the sandbox toolchain does not include this repo's version.
mise install || return 1
shims="$(mise activate --shims bash)" || return 1
eval "$shims"

bundle install || return 1
mise reshim || return 1
