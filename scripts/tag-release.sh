#!/usr/bin/env bash
# =============================================================================
# tag-release.sh
# One-shot script: cut v1.0.0 annotated tag and open GitHub Releases UI
# Repository: De-ASI-INTERFACE/x402-solana-extension
# Author: Richard Patterson
# Date: 2026-07-07
# =============================================================================
set -euo pipefail

REPO_URL="https://github.com/De-ASI-INTERFACE/x402-solana-extension"
TAG="v1.0.0"
COMMIT="0909f39b5df5039acc9d2396e250f7f23087865e"
MESSAGE="x402-Solana Extension v1.0.0 — Richard Patterson"

echo "[x402-solana-extension] Cutting tag $TAG against $COMMIT"

# Ensure we are in the repo root
if [ ! -f "lakefile.lean" ]; then
  echo "ERROR: Run this script from the root of x402-solana-extension."
  exit 1
fi

# Fetch latest
git fetch origin

# Create annotated tag
git tag -a "$TAG" "$COMMIT" -m "$MESSAGE"

# Push tag
git push origin "$TAG"

echo ""
echo "Tag $TAG pushed successfully."
echo ""
echo "Now publish the release at:"
echo "  $REPO_URL/releases/new?tag=$TAG"
echo ""
echo "Paste the contents of RELEASE_NOTES.md as the release body."
echo "Set title: x402-Solana Extension v1.0.0 — Richard Patterson"
echo "Check: Set as latest release"
echo "Click: Publish release"
