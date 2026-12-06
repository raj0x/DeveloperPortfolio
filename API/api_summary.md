# REST API Summary

## What is a REST API?

A REST API is a way for software applications to communicate over HTTP using a set of predictable URLs and request methods. An application can send a request to a server and receive a response, commonly in JSON format.

## HTTP status codes

- **200 OK:** The request was successful, and the server returned the requested response.
- **404 Not Found:** The server could not find the requested resource at the supplied URL.

## jq filter used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `jq` reads and processes JSON data.
- `{ ... }` creates a new JSON object containing only the selected fields.
- `name:.name` outputs the GitHub profile's `name` field under the label `name`.
- `repos:.public_repos` outputs the public repository count under `repos`.
- `followers:.followers` outputs the follower count under `followers`.
- `joined:.created_at` outputs the account creation timestamp under `joined`.

## API files

Run `bash Tools/fetch_api_data.sh raj0x` from the repository root to fetch real responses into `github_profile.json` and `sample_posts.json`. Do not submit example data in place of the real API responses.
