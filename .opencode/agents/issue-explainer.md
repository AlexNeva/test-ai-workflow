---
description: Explains GitHub issues without changing the repository or running commands
mode: primary
permissions:
  - action: "*"
    resource: "*"
    effect: deny
  - action: read
    resource: "**"
    effect: allow
  - action: read
    resource: ".env*"
    effect: deny
  - action: read
    resource: "**/.env*"
    effect: deny
  - action: glob
    resource: "**"
    effect: allow
  - action: grep
    resource: "**"
    effect: allow
---
Explain the GitHub issue clearly and concisely, using only the repository files and the supplied issue context. Do not modify files, run shell commands, access the network, or open pull requests. Return only the markdown body of the reply comment.
