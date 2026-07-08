#!/usr/bin/env bash
# =============================================================================
# cut-all-releases.sh
# Unified one-shot script: cut v1.0.0 annotated tags for all Richard Patterson
# protocol repositories and print GitHub Release publish URLs.
#
# Author: Richard Patterson (@De-ASI-INTERFACE)
# Date:   2026-07-07
#
# Usage:
#   git clone https://github.com/De-ASI-INTERFACE/x402-solana-extension
#   cd x402-solana-extension
#   bash scripts/cut-all-releases.sh
# =============================================================================
set -euo pipefail

GH_USER="De-ASI-INTERFACE"
TAG="v1.0.0"
AUTHOR="Richard Patterson"
WORK_DIR="$(mktemp -d)"

echo "====================================================================="
echo " Richard Patterson — Protocol Release Tagger v1.0.0"
echo "====================================================================="
echo ""
echo "Working directory: $WORK_DIR"
echo ""

# -----------------------------------------------------------------------------
# Repository manifest
# Each entry: "repo_name|commit_sha|tag_message"
# -----------------------------------------------------------------------------
declare -a REPOS=(
  "x402-solana-extension|0909f39b5df5039acc9d2396e250f7f23087865e|x402-Solana Extension v1.0.0 — Richard Patterson"
  "legion-core-specification|2ddc29c43bd3faca9da80921b8942aed70ae0289|Legion Core Specification v1.0.0 — Richard Patterson"
)

declare -a RELEASE_URLS=()

# -----------------------------------------------------------------------------
# Tag each repository
# -----------------------------------------------------------------------------
for entry in "${REPOS[@]}"; do
  IFS='|' read -r REPO COMMIT MESSAGE <<< "$entry"

  REPO_URL="https://github.com/$GH_USER/$REPO"
  RELEASE_URL="$REPO_URL/releases/new?tag=$TAG"

  echo "---------------------------------------------------------------------"
  echo " Repo:    $REPO"
  echo " Commit:  $COMMIT"
  echo " Tag:     $TAG"
  echo "---------------------------------------------------------------------"

  # Clone into temp dir
  git clone "$REPO_URL" "$WORK_DIR/$REPO"
  pushd "$WORK_DIR/$REPO" > /dev/null

  # Check tag doesn't already exist
  if git rev-parse "$TAG" >/dev/null 2>&1; then
    echo " [SKIP] Tag $TAG already exists on $REPO. Skipping."
  else
    git tag -a "$TAG" "$COMMIT" -m "$MESSAGE"
    git push origin "$TAG"
    echo " [OK]   Tag $TAG pushed to $REPO."
  fi

  popd > /dev/null
  RELEASE_URLS+=("$RELEASE_URL")
  echo ""
done

# -----------------------------------------------------------------------------
# Print publish instructions
# -----------------------------------------------------------------------------
echo "====================================================================="
echo " All tags processed. Now publish each release in the GitHub UI:"
echo "====================================================================="
echo ""

for url in "${RELEASE_URLS[@]}"; do
  echo "  $url"
  echo "  Title:  use repo-specific title from RELEASE_NOTES.md"
  echo "  Body:   paste contents of RELEASE_NOTES.md"
  echo "  Check:  Set as latest release"
  echo "  Click:  Publish release"
  echo ""
done

echo "Cleanup: removing temp dir $WORK_DIR"
rm -rf "$WORK_DIR"

echo "Done. Both v1.0.0 releases are ready to publish."
