# GitHub Repository Setup Instructions

To push this repository to GitHub, follow these steps:

## 1. Create a GitHub Repository

1. Go to https://github.com/new
2. Enter "devops-simple-web-app" as the repository name
3. Click "Create repository"
4. DO NOT initialize with README (we already have one)

## 2. Push to GitHub

After creating the repository on GitHub, run these commands:

```bash
git remote add origin https://github.com/YOUR_USERNAME/devops-simple-web-app.git
git branch -M main
git push -u origin main
```

Replace `YOUR_USERNAME` with your actual GitHub username.

## 3. Verify

Visit https://github.com/YOUR_USERNAME/devops-simple-web-app to see your repository.

---

## Local Git Demonstration

The following commands have been executed locally:

```bash
git init                    # Initialize local repository
git add .                   # Stage all files
git commit -m "Initial commit: Add simple web application"  # Make initial commit
git checkout -b feature/ui-improvements   # Create feature branch
# (make changes and commits)
git checkout main           # Switch back to main
git merge feature/ui-improvements        # Merge feature branch
```

This demonstrates the full Git workflow that would be used with GitHub.
