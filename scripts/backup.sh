#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || -z "$1" ]]; then
  echo 'Usage: bash scripts/backup.sh <backup-folder>' >&2
  exit 2
fi

repo_url=${LEGAL_FEE_BACKUP_URL:-https://github.com/miyu6272/legal.fee.git}
mkdir -p -- "$1"
destination=$(cd -- "$1" && pwd -P)
stamp=$(date -u +%Y-%m-%d_%H%M%SZ)
scratch=$(mktemp -d "$destination/.legal-fee-XXXXXXXX")
trap 'rm -rf -- "$scratch"' EXIT

git clone --mirror -- "$repo_url" "$scratch/repo.git"
git -C "$scratch/repo.git" bundle create "$scratch/backup.bundle" --all
git -C "$scratch/repo.git" bundle verify "$scratch/backup.bundle"

# Publish the completed file from the same filesystem.
suffix=${scratch##*-}
output="$destination/legal-fee_${stamp}_${suffix}.bundle"
test ! -e "$output"
mv -- "$scratch/backup.bundle" "$output"
printf '%s\n' "$output"
