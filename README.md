# ilchenkoib.github.io

## Switch the homepage

From the repository directory, choose a version:

```bash
./scripts/switch-site.sh draft
./scripts/switch-site.sh blocker
```

The script changes `index.html` locally only. It refuses to overwrite uncommitted changes to that file. To publish the selected version, run the `git add`, `git commit` and `git push` commands printed by the script. GitHub Pages may take a few minutes to update.

Edit `drafts/homepage-v1.html` to update the draft, and `drafts/blocker.html` to update the placeholder. Re-run the script to copy the desired version to `index.html`. The repository and draft are public, including when the blocker is live; do not put confidential information in them.
