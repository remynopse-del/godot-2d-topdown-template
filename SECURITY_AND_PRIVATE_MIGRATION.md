# Greenfield repository and asset security

## Current repository state

The working repository is currently a **public fork** of `stesproject/godot-2d-topdown-template`. GitHub's fork-network visibility restriction prevents converting this fork directly to private. Do not attempt to bypass that restriction or delete the fork as a shortcut.

## Required separation

- Keep this fork as the public development mirror until an independent repository is created.
- Create a new repository named `Greenfield` (or `greenfield-game`) with **Private** visibility, not using GitHub's Fork button.
- Migrate only Greenfield-authored project files and reviewed MIT template-derived code. Preserve attribution and applicable licences.
- Keep the Cainos Pixel Art Top Down source ZIP, Unity package, extracted source atlases and any modified source atlas files in a separate private asset repository or private storage.
- Do not commit the source asset ZIP, Unity package, extracted atlas PNGs, API keys, access tokens, signing keys, passwords, personal data or private build credentials to this public fork.
- Use GitHub Actions repository secrets for credentials. Use short-lived, least-privilege tokens where possible. Never echo secrets in logs.

## If anything sensitive was ever committed

1. Revoke/rotate the credential at the service that issued it immediately.
2. Remove it from the current tree.
3. Treat the old value as compromised even after deleting the file; history may still contain it.
4. Only rewrite history after making a backup and understanding collaborator impact. Rotation is the priority.

## Safe CI policy

- Use temporary debug signing material for test APKs only.
- Do not use a production signing key in this public repository.
- Keep artifact retention short where possible.
- Review workflow permissions and grant only the scopes a job requires.
- Never publish the private asset bundle as a GitHub Pages or Actions artifact.

## Private repository creation

Create a **new empty repository** through GitHub's New repository page and explicitly select Private:
https://github.com/new

Do not select "Fork". Once it exists, migrate the project and add the private asset repository as a separately authenticated build input. This avoids the fork visibility restriction while preserving this public fork as an upstream/reference mirror.
