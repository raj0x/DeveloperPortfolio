# Start Here - Windows + Ubuntu WSL workflow

This guide is for Raj's Windows laptop. Use **Ubuntu WSL for all Linux, Bash, Git, curl, jq, and Git push commands**. Do not switch between PowerShell, Git Bash, and WSL in the middle of the assignment. PowerShell is used only for checking/installing WSL.

## 1. Install or open Ubuntu WSL

Open **Windows PowerShell as Administrator** and check:

```powershell
wsl --status
wsl --list --verbose
```

If Ubuntu is not installed, run:

```powershell
wsl --install -d Ubuntu
```

Restart Windows if requested. Open **Ubuntu** from the Start menu and create a Linux username and password. The password will not appear on screen while typing; that is normal.

If Ubuntu is already listed by `wsl --list --verbose`, do not install it again. Open it from Start or run `wsl -d Ubuntu` from PowerShell.

## 2. Install Linux tools

Inside the **Ubuntu** terminal:

```bash
sudo apt update
sudo apt install git curl jq unzip nano -y
```

Configure Git once. Replace the email with an email verified on your GitHub account:

```bash
git config --global user.name "Raj Gupta"
git config --global user.email "YOUR_VERIFIED_GITHUB_EMAIL"
git config --global init.defaultBranch main
```

Check tools:

```bash
git --version
curl --version | head -n 1
jq --version
```

## 3. Create your own empty GitHub repository

In a browser, sign in to **your own** GitHub account (`raj0x`). Create a new repository:

- Repository name: `DeveloperPortfolio`
- Visibility: Public
- Do not add a README, .gitignore, or licence during creation (the starter package already contains these files).

Do not clone your friend's repository. The assignment is individual.

## 4. Put the ZIP in your Ubuntu home folder

Download `DeveloperPortfolio_Capstone_Raj_StepByStep.zip` in Windows. Then, in Ubuntu:

```bash
mkdir -p ~/Downloads
explorer.exe ~/Downloads
```

A Windows File Explorer window opens at the Ubuntu Downloads folder. Copy the downloaded ZIP into that window and close it.

Back in Ubuntu:

```bash
ls -lh ~/Downloads/DeveloperPortfolio_Capstone_Raj_StepByStep.zip
mkdir -p ~/starter
unzip ~/Downloads/DeveloperPortfolio_Capstone_Raj_StepByStep.zip -d ~/starter
```

## 5. Clone your repository exactly once and copy the starter files

```bash
cd ~
git clone https://github.com/raj0x/DeveloperPortfolio.git
cp -a ~/starter/DeveloperPortfolio/. ~/DeveloperPortfolio/
cd ~/DeveloperPortfolio
```

Check you are in the correct folder:

```bash
pwd
ls -la
find . -maxdepth 2 -type f | sort
```

The `pwd` output should end in `/DeveloperPortfolio`. Do **not** clone the repository again from inside itself. Do **not** create `DeveloperPortfolio/DeveloperPortfolio/`.

If `git clone` says the repository is empty, that is expected for the empty repository created in Step 3.

## 6. Personalize before submission

Known details already filled in: Raj Gupta, GitHub `raj0x`, K.R. Mangalam University, B.Tech CSE. You must still fill in your exact roll number, LinkedIn URL, email, and confirm your batch/graduation year.

Edit these files in VS Code or a text editor:

- `README.md` - replace `UPDATE_LINKEDIN_URL` and link the three actual screenshots.
- `index.html` - confirm name, university, batch, skills, GitHub, and LinkedIn.
- `Portfolio/learning_roadmap.md` - review that it honestly describes your current skills and goals.
- `ShellScripts/sysinfo.sh` - replace `UPDATE_ROLL_NUMBER` with your exact roll number, or set the `ROLL_NUMBER` environment variable before running it.
- `Portfolio/resume.pdf` - it currently contains placeholders for LinkedIn, email, batch, and graduation year. Do not submit it until a final one-page version with your real details replaces it.

Open the project in VS Code from the Ubuntu terminal if the `code` command is installed:

```bash
code .
```

## 7. Complete Question 1 - Linux documentation

Set your roll number for this terminal session, then collect real system details and command outputs:

```bash
export STUDENT_NAME="Raj Gupta"
export ROLL_NUMBER="YOUR_EXACT_ROLL_NUMBER"
bash Tools/collect_linux_data.sh
```

Review the generated files:

```bash
cat Linux/system_profile.md
cat Linux/commands_output.txt
```

The script records the actual Linux environment. If you use WSL or a virtual machine, some hardware/storage details may be virtualized or unavailable. Do not guess an SSD/HDD type; check the device information and describe any limitation accurately.

Commit and push Question 1:

```bash
git add Linux/
git commit -m "docs: add Linux system profile and command outputs"
git push origin main
```

## 8. Complete Question 2 - Shell scripts

Make the scripts executable and run the system report:

```bash
chmod +x ShellScripts/*.sh Tools/*.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
cat ShellScripts/sysinfo_output.txt
```

Test the backup script's usage check and then create a real backup:

```bash
./ShellScripts/backup.sh
./ShellScripts/backup.sh "$HOME/DefinitelyNotARealFolder"
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
ls -lh "$HOME/DeveloperPortfolio_Backups"
cat "$HOME/DeveloperPortfolio_Backups/backup.log"
```

The first two calls should show an appropriate error/usage message. The third should show a successful `.tar.gz` filename and its size.

Commit and push Question 2:

```bash
git add ShellScripts/
git commit -m "feat: add system report and folder backup scripts"
git push origin main
```

## 9. Complete Question 3 - GitHub and APIs

Fetch real API responses for your GitHub username:

```bash
bash Tools/fetch_api_data.sh raj0x
```

Display the requested GitHub fields and count the sample posts:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq 'length' API/sample_posts.json
```

Check an HTTP 200 response:

```bash
curl -s -o /dev/null -w 'GitHub profile status: %{http_code}\n' https://api.github.com/users/raj0x
```

Check a 404 example using an intentionally nonexistent account name:

```bash
curl -s -o /dev/null -w 'Missing user status: %{http_code}\n' https://api.github.com/users/raj0x-this-user-should-not-exist-928374
```

Review `API/api_summary.md`. It explains REST APIs, HTTP 200/404, and the `jq` filter.

Commit the API explanation and data in separate meaningful commits:

```bash
git add API/api_summary.md API/README.md
git commit -m "docs: explain REST APIs and JSON extraction"
git push origin main

git add API/github_profile.json API/sample_posts.json
git commit -m "data: add GitHub and JSONPlaceholder API responses"
git push origin main
```

## 10. Complete Question 4 - resume, roadmap, profiles, website

### Resume and roadmap

Replace `Portfolio/resume.pdf` with your final one-page resume PDF. It must include your real email, LinkedIn and GitHub URLs, education, skills, and a DeveloperPortfolio project link. Review `Portfolio/learning_roadmap.md` and update anything that is not accurate.

```bash
git add Portfolio/
git commit -m "docs: add technical resume and learning roadmap"
git push origin main
```

### GitHub profile README

Create or update a **public repository named exactly `raj0x`** on your account. Its root `README.md` should contain the content from `GitHub-Profile-README/README.md`. If that special profile repository already exists, update it rather than creating a second one. Add a professional photo, a truthful bio mentioning KRMU and at least two skills, and pin `DeveloperPortfolio` on your profile.

### LinkedIn

Complete the photo, headline, and education section. Add `DeveloperPortfolio` under Projects with the link:

`https://github.com/raj0x/DeveloperPortfolio`

### Website

Check `index.html` locally. From the repository root, you can run:

```bash
python3 -m http.server 8000
```

Open `http://localhost:8000` in your browser. Stop the server with `Ctrl+C` when finished.

Then commit the root README and website after all real links and text are ready:

```bash
git add README.md
git commit -m "docs: complete project README and evidence links"
git push origin main

git add index.html
git commit -m "feat: add personal GitHub Pages portfolio website"
git push origin main
```

## 11. Enable GitHub Pages

On GitHub, open your `DeveloperPortfolio` repository:

1. Select **Settings**.
2. Select **Pages** in the sidebar.
3. Under **Build and deployment**, set Source to **Deploy from a branch**.
4. Select branch `main` and folder `/(root)`.
5. Click **Save**.

The expected address is `https://raj0x.github.io/DeveloperPortfolio/`. Open it after the deployment completes and verify the page and links.

## 12. Final verification

```bash
bash Tools/verify_submission.sh
git status
git log --oneline
git remote -v
```

The assignment requires at least 8 commits. This package's suggested sequence creates more than 8 meaningful commits when completed in order. Push after each commit, and do not create fake commits for work you have not actually completed.

## 13. Authentication note

When `git push` asks you to authenticate, complete the GitHub browser/device sign-in if offered. If Git asks for a password over HTTPS, GitHub account passwords are not accepted for Git operations; use a Personal Access Token with the minimum repository Contents permission instead. Never paste a token into source files, screenshots, or chat.
