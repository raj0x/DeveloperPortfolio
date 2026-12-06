# API output generation

The two JSON response files are intentionally generated at run time so that they contain the real responses for the date you perform the assignment.

From the repository root, run:

```bash
sudo apt update
sudo apt install curl jq -y
bash Tools/fetch_api_data.sh raj0x
```

This creates:
- `API/github_profile.json`
- `API/sample_posts.json`

Then verify the required extracts:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat API/sample_posts.json | jq length
```
