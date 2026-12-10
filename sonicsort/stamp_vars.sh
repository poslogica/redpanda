#!/usr/bin/env bash
# Workspace-status variables for a Docker build, where the context has no .git
# for bazel/stamp_vars.sh to read. basewarden passes the fork's tag
# (RPK_VERSION) and HEAD (COMMIT_ID) as build args -- the same values rpk is
# stamped with -- so the broker reports them instead of the 0.0.0/zeros
# defaults.
set -eu
echo "STABLE_GIT_LATEST_TAG ${RPK_VERSION:-v0.0.0}"
echo "STABLE_GIT_COMMIT ${COMMIT_ID:-0000000000000000000000000000000000000000}"
echo "STABLE_GIT_TREE_DIRTY "
