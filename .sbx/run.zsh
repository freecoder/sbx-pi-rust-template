#!/bin/zsh
set -eu

# Get the directory where this script lives
script_dir="${0:A:h}"

# Get the parent directory (equivalent to ..)
working_dir="${script_dir:h}"

sandbox_name="sbx-pi-rust-sandbox"

# Always remove the sandbox on exit (even on Ctrl+C or non-zero exit)
cleanup() {
    sbx rm --force "$sandbox_name" >/dev/null 2>&1 || true
}
trap cleanup EXIT

# Run the sandbox command (sandbox kit as first positional arg, workspace second)
sbx run \
    --name "$sandbox_name" \
    "$script_dir" \
    "$working_dir"

