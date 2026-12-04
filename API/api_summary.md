# API Summary

## What is a REST API?
A REST API lets programs talk to each other over HTTP. A client sends a request to a URL, and the server replies with data, usually in JSON.

## HTTP Status Codes
- 200: the request succeeded.
- 404: the requested resource was not found.

## jq Filter
`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

- `{ }` builds a new JSON object
- `name:.name` takes the profile name
- `repos:.public_repos` takes the public repository count
- `followers:.followers` takes the follower count
- `joined:.created_at` takes the account creation date
