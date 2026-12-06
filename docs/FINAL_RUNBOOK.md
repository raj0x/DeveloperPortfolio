# Final Runbook - From ZIP to Submission

## A. Create the GitHub repository and copy the project

1. Sign in to GitHub and create a **Public** repository named exactly `DeveloperPortfolio`.
2. For the cleanest setup, create it without adding a README, `.gitignore`, or licence (those files are already included here).
3. On your Linux terminal, clone your new repository:

   ```bash
   git clone https://github.com/raj0x/DeveloperPortfolio.git
   cd DeveloperPortfolio
   ```

4. Extract this ZIP on your computer. Copy the *contents* of the extracted `DeveloperPortfolio` folder into the cloned `DeveloperPortfolio` folder. Do not create a second nested `DeveloperPortfolio/DeveloperPortfolio/` folder.
5. Continue all remaining commands from the cloned repository root.

If the GitHub repository already contains a README or other starter files, do not overwrite useful work without checking it first.

## B. Prepare Linux and collect the real machine information

This assignment expects a Linux terminal. You can use your existing Ubuntu WSL2 or Ubuntu virtual machine. If you use a VM/WSL, the collected data may describe that Linux environment rather than your physical Windows host.

Install the required tools:

```bash
sudo apt update
sudo apt install curl jq -y
```

Set the student details for the system report (replace the roll number):

```bash
export STUDENT_NAME="Raj Gupta"
export ROLL_NUMBER="YOUR_ROLL_NUMBER"
```

Generate the live system profile and command outputs:

```bash
bash Tools/collect_linux_data.sh
```

Review `Linux/system_profile.md` and `Linux/commands_output.txt`. Check that the storage device/type shown matches your environment. If the environment exposes a virtual disk and does not identify SSD/HDD, report that honestly rather than guessing.

## C. Run the Bash scripts

Ensure executable permissions:

```bash
chmod +x ShellScripts/*.sh Tools/*.sh
```

Run the system report and save its output:

```bash
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
```

Run the backup script (from the repository root):

```bash
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Check the backup folder and log:

```bash
ls -lh "$HOME/DeveloperPortfolio_Backups"
cat "$HOME/DeveloperPortfolio_Backups/backup.log"
```

Then capture `Screenshots/backup_demo.png` as described in `Screenshots/README.md`.

## D. Fetch real API data

```bash
bash Tools/fetch_api_data.sh raj0x
```

Inspect the extracted GitHub profile fields and post count:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat API/sample_posts.json | jq length
```

Open `API/api_summary.md` and make sure you understand the definitions and jq filter.

## E. Finish the resume and personal profile details

Replace the placeholders in:

- `Portfolio/resume.pdf` (regenerate the PDF after providing final contact details)
- `Portfolio/learning_roadmap.md` if you want to adjust your goals
- `README.md`
- `GitHub-Profile-README/README.md`
- `index.html`

Create a separate public GitHub repository named exactly `raj0x` for your GitHub profile README, then copy the contents of `GitHub-Profile-README/README.md` into that repository's `README.md`.

On LinkedIn, add DeveloperPortfolio under **Projects** with the repository URL. Complete your headline and education section. Capture the two profile screenshots as described in `Screenshots/README.md`.

## F. Publish the portfolio website

1. Open the `DeveloperPortfolio` repository on GitHub.
2. Go to **Settings -> Pages**.
3. Under Build and deployment, choose **Deploy from a branch**.
4. Select branch `main` and folder `/ (root)`, then Save.
5. Open `https://raj0x.github.io/DeveloperPortfolio` after deployment and check every link and section.

## G. Verify before submitting

```bash
bash Tools/verify_submission.sh
```

Resolve every missing item reported by the checker. Review the GitHub repository in a browser and confirm the required folders and final files are visible.

Keep the terminal and relevant browser tabs open for live evaluation. Never claim that a screenshot, API call, deployment, or test was completed unless you actually performed it.
