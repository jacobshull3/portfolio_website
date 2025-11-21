#!/bin/bash

# Script to push portfolio to GitHub
# Usage: ./push-to-github.sh YOUR_GITHUB_USERNAME YOUR_REPO_NAME

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: ./push-to-github.sh YOUR_GITHUB_USERNAME YOUR_REPO_NAME"
    echo "Example: ./push-to-github.sh jacobshull portfolio-website"
    exit 1
fi

GITHUB_USER=$1
REPO_NAME=$2

echo "Setting up remote repository..."
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git 2>/dev/null || git remote set-url origin https://github.com/$GITHUB_USER/$REPO_NAME.git

echo "Ensuring we're on main branch..."
git branch -M main

echo "Pushing to GitHub..."
git push -u origin main

echo "Done! Your code is now on GitHub at: https://github.com/$GITHUB_USER/$REPO_NAME"

