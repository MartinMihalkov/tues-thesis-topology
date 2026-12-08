#!/bin/bash

# Navigate to your git repository directory
cd /home/labuser/.clab/martin-diplomna || exit

# Check if there are any changes (tracked or untracked)
git pull
if [[ -n $(git status --porcelain) ]]; then
    echo "$(date): Changes detected. Committing and pushing..."
    git checkout dev
    git add -A
    git commit -m "Auto-commit: $(date '+%Y-%m-%d %H:%M:%S')"
        git -c user.name="Lab Auto-Bot" -c user.email="martinmihalkov4@gmail.com" commit -m "Auto-commit: $(date '+%Y-%m-%d %H:%M:%S')"
    git push origin dev
else
    echo "$(date): No changes detected. Skipping."
fi

