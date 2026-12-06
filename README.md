# DeveloperPortfolio

A first-year B.Tech Computer Science portfolio and CS Fundamentals capstone project. This repository brings together Linux system documentation, Bash automation, Git/GitHub workflow, REST API practice, a learning roadmap, and a simple personal portfolio website.

> **Before submission:** replace every `UPDATE_...` / `ADD_...` placeholder, generate the machine-specific files from your own Linux environment, add your own screenshots, and verify every command. Do not submit the example/placeholder API data.

## About

I'm **Raj Gupta**, a first-year B.Tech Computer Science and Engineering student at **K.R. Mangalam University (KRMU)**. I'm building my foundations in programming, problem-solving, web development, Linux, and developer tools.

- GitHub: [github.com/raj0x](https://github.com/raj0x)
- LinkedIn: `UPDATE_LINKEDIN_URL`

## Capstone Sections

| Section | Contents |
|---|---|
| [Question 1 - Linux](Linux/system_profile.md) | Hardware/system profile, binary conversions, and Linux command outputs |
| [Question 2 - Shell Scripts](ShellScripts/) | System information report and folder backup automation |
| [Question 3 - GitHub & APIs](API/) | GitHub profile API, JSONPlaceholder data, and REST API summary |
| [Question 4 - Portfolio & Roadmap](Portfolio/) | Technical resume and semester-wise learning roadmap |

## Website

The portfolio website is in [`index.html`](index.html). After enabling GitHub Pages, it should be available at:

`https://raj0x.github.io/DeveloperPortfolio`

## Screenshots

Add the screenshots you personally capture during testing/evaluation:

- `Screenshots/backup_demo.png`
- `Screenshots/github_profile.png`
- `Screenshots/linkedin_profile.png`

See [Screenshots/README.md](Screenshots/README.md) for exact instructions.

## Run the project

Run these scripts from the repository root in Ubuntu/Linux (or a Linux environment such as WSL2/Ubuntu VM):

```bash
bash Tools/collect_linux_data.sh
bash ShellScripts/sysinfo.sh
bash ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
bash Tools/fetch_api_data.sh raj0x
bash Tools/verify_submission.sh
```

The scripts that are required to be executable are already marked executable in this package. If your extraction tool removes executable permissions, run:

```bash
chmod +x ShellScripts/*.sh Tools/*.sh
```

## Repository requirements

- Repository visibility: **Public**
- Repository name: **DeveloperPortfolio**
- At least **8 meaningful commits** with Conventional Commit prefixes (`feat:`, `docs:`, `data:`, `chore:`)
- Root `.gitignore` and this `README.md`
- Required folders: `Linux/`, `ShellScripts/`, `API/`, `Portfolio/`, and `Screenshots/`

See [`docs/FINAL_RUNBOOK.md`](docs/FINAL_RUNBOOK.md) and [`docs/COMMIT_PLAN.md`](docs/COMMIT_PLAN.md) before submission.
