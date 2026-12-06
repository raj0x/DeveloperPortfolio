# Git Commit Plan (9 commits)

The assignment requires at least 8 commits and says not to batch all work into one final commit. Make each commit after the matching task is completed and reviewed. Run these from the repository root. If a file is not ready yet, do not create a fake placeholder commit for it; finish the task first.

### Commit 1 - Repository foundation

```bash
git add .gitignore README.md docs/ Screenshots/README.md GitHub-Profile-README/
git commit -m "chore: add repository structure and project documentation"
```

### Commit 2 - Question 1: Linux profile and outputs

After running `bash Tools/collect_linux_data.sh` and checking both generated files:

```bash
git add Linux/system_profile.md Linux/commands_output.txt
git commit -m "docs: add Linux system profile and command outputs"
```

### Commit 3 - Question 2: Bash scripts and report

After testing both scripts and generating the output file:

```bash
git add ShellScripts/sysinfo.sh ShellScripts/sysinfo_output.txt ShellScripts/backup.sh
git commit -m "feat: add system report and folder backup scripts"
```

### Commit 4 - Helper automation

```bash
git add Tools/
git commit -m "chore: add Linux collection and API helper tools"
```

### Commit 5 - API explanation

```bash
git add API/api_summary.md API/README.md
git commit -m "docs: explain REST APIs and JSON field extraction"
```

### Commit 6 - Real API responses

Only after `bash Tools/fetch_api_data.sh raj0x` succeeds:

```bash
git add API/github_profile.json API/sample_posts.json
git commit -m "data: add GitHub and JSONPlaceholder API responses"
```

### Commit 7 - Question 4: resume and roadmap

After replacing contact placeholders and checking the one-page resume:

```bash
git add Portfolio/
git commit -m "docs: add technical resume and learning roadmap"
```

### Commit 8 - Your real screenshots

After you personally capture the three required images:

```bash
git add Screenshots/backup_demo.png Screenshots/github_profile.png Screenshots/linkedin_profile.png
git commit -m "docs: add capstone demonstration and profile screenshots"
```

### Commit 9 - Portfolio website

After checking the site locally and on GitHub Pages:

```bash
git add index.html
git commit -m "feat: add personal portfolio website"
```

Finally verify:

```bash
git log --oneline
```

These commands create nine meaningful commits when you carry them out in sequence. They are a suggested workflow, not a substitute for actually completing and checking each task.
