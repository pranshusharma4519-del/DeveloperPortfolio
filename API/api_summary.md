# API Summary

## What is a REST API?
A REST API is a way for programs to talk to each other over the internet using normal web requests. A client sends a request to a URL (for example, to get a user's data), and the server replies with the data, usually in JSON format. It uses standard HTTP methods like GET, POST, PUT and DELETE.

## HTTP Status Codes Observed
- **200 OK**: The request worked, and the server returned the data. I got this when fetching my GitHub profile and the JSONPlaceholder posts.
- **404 Not Found**: The server could not find what I asked for. I got this when requesting a GitHub user and a post (`/posts/99999`) that don't exist.

## jq Filter Used
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `cat API/github_profile.json`: prints the saved JSON file.
- `|`: passes that output into `jq` as its input.
- `jq '...'`: reads and filters JSON.
- `{ ... }`: builds a new JSON object containing only the fields I chose.
- `name:.name`: takes the `name` field from the profile and labels it `name`.
- `repos:.public_repos`: takes `public_repos` and labels it `repos`.
- `followers:.followers`: takes the follower count.
- `joined:.created_at`: takes the account creation date and labels it `joined`.

## Other jq command used
`cat API/sample_posts.json | jq length` prints how many items are in the posts array (100).
