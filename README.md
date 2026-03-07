# stevo1403.github.io

## CI Migration (Temporary)

As of March 7, 2026, CI validation for this repo is run via Buildkite on a self-hosted agent.

- Buildkite pipeline source: `.buildkite/pipeline.yml`
- Validation script: `scripts/ci/buildkite/validate.sh`
- GitHub Pages publishing remains unchanged (GitHub Pages serves from `main` branch root).

## Backup and Rollback

Backup refs created before migration:

- Branch: `backup/gha-stevo1403-github-io-2026-03-07`
- Tag: `backup-gha-stevo1403-github-io-2026-03-07`

Rollback procedure:

1. Disable or pause the Buildkite pipeline for this repo.
2. Reset to backup if needed:
   - `git checkout main`
   - `git reset --hard backup-gha-stevo1403-github-io-2026-03-07`
   - `git push --force-with-lease`
