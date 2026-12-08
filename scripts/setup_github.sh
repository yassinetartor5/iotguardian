#!/usr/bin/env bash
# Crée le dépôt GitHub de l'équipe, pousse la branche main et la protège.
#
#   ./scripts/setup_github.sh iotguardian public
#
# Prérequis : GitHub CLI installé et connecté (gh auth login), un premier commit sur main.
# La protection de branche est gratuite sur un dépôt public. Sur un dépôt privé, il faut
# GitHub Pro (offert avec le GitHub Student Developer Pack).

set -euo pipefail

NAME="${1:?usage : setup_github.sh <nom-du-depot> [public|private]}"
VISIBILITY="${2:-public}"

gh repo create "$NAME" "--$VISIBILITY" --source . --remote origin --push
REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"

# Fusion uniquement par « Squash and merge », branche supprimée après fusion.
gh repo edit "$REPO" --enable-squash-merge --enable-merge-commit=false \
    --enable-rebase-merge=false --delete-branch-on-merge

# main protégée : CI « Lint et tests » verte et une relecture obligatoires.
gh api -X PUT "repos/$REPO/branches/main/protection" --input - <<'JSON'
{
  "required_status_checks": { "strict": true, "contexts": ["Lint et tests"] },
  "enforce_admins": false,
  "required_pull_request_reviews": { "required_approving_review_count": 1, "dismiss_stale_reviews": true },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON

echo
echo "Dépôt prêt : https://github.com/$REPO"
echo "Inviter chaque membre : gh api -X PUT repos/$REPO/collaborators/<pseudo> -f permission=push"
