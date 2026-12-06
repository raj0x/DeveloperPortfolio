#!/usr/bin/env bash
# Author: Raj Gupta
# Purpose: Check whether the main capstone deliverables are present.

set -u
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
missing=0
check_file() {
    local rel="$1"
    if [[ -s "$ROOT_DIR/$rel" ]]; then
        printf 'OK      %s\n' "$rel"
    else
        printf 'MISSING %s\n' "$rel"
        missing=$((missing + 1))
    fi
}

cd "$ROOT_DIR"
check_file '.gitignore'
check_file 'README.md'
check_file 'Linux/system_profile.md'
check_file 'Linux/commands_output.txt'
check_file 'ShellScripts/sysinfo.sh'
check_file 'ShellScripts/sysinfo_output.txt'
check_file 'ShellScripts/backup.sh'
check_file 'API/github_profile.json'
check_file 'API/sample_posts.json'
check_file 'API/api_summary.md'
check_file 'Portfolio/resume.pdf'
check_file 'Portfolio/learning_roadmap.md'
check_file 'Screenshots/backup_demo.png'
check_file 'Screenshots/github_profile.png'
check_file 'Screenshots/linkedin_profile.png'
check_file 'index.html'

if [[ -f Linux/commands_output.txt ]] && grep -q '^PLACEHOLDER' Linux/commands_output.txt; then
    echo 'ACTION  Regenerate Linux/commands_output.txt using Tools/collect_linux_data.sh'
    missing=$((missing + 1))
fi
if [[ -f ShellScripts/sysinfo_output.txt ]] && grep -q '^PLACEHOLDER' ShellScripts/sysinfo_output.txt; then
    echo 'ACTION  Generate ShellScripts/sysinfo_output.txt by running sysinfo.sh with your details'
    missing=$((missing + 1))
fi
if [[ -f API/github_profile.json ]] && ! jq -e '.login' API/github_profile.json >/dev/null 2>&1; then
    echo 'ACTION  Fetch a real GitHub profile response; current JSON may be placeholder/invalid'
    missing=$((missing + 1))
fi
if [[ -f API/sample_posts.json ]] && ! jq -e 'type == "array"' API/sample_posts.json >/dev/null 2>&1; then
    echo 'ACTION  Fetch a real JSONPlaceholder posts response; current JSON may be placeholder/invalid'
    missing=$((missing + 1))
fi

if [[ -f Portfolio/resume.pdf ]] && command -v pdfinfo >/dev/null 2>&1; then
    pages="$(pdfinfo Portfolio/resume.pdf 2>/dev/null | awk '/^Pages:/ {print $2}')"
    if [[ "$pages" != "1" ]]; then
        echo "ACTION  Check that the resume is one page (detected: ${pages:-unknown})"
        missing=$((missing + 1))
    fi
fi

if [[ "$missing" -eq 0 ]]; then
    echo 'Basic file checks passed. Also verify the content, 8+ Git commits, public visibility, and GitHub Pages manually.'
else
    echo "\n$missing check(s) need attention. See docs/FINAL_RUNBOOK.md."
    exit 1
fi
