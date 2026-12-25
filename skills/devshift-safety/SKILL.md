---
name: devshift-safety
description: "Use whenever working with files, secrets, remote access, Docker, production config, Git, deployment, databases, certificates, or environment variables."
---

# Safety Skill

## Secret policy

Never read, print, copy, summarize, or expose real secrets from:

- .env
- .env.*
- secrets.json
- production app config
- private keys
- certificates
- SSH keys
- tokens
- passwords
- real connection strings

If a command might print secrets, do not run it.

## Dangerous commands

Never run without explicit approval:

- git push
- deploy scripts
- docker compose down
- docker system prune
- rm -rf
- reboot
- shutdown
- mkfs
- dd
- kubectl delete
- drop database
- drop table
- truncate

## Git policy

- Use git status before work.
- Use git diff after work.
- Do not commit unless explicitly asked.
- Do not push unless explicitly asked.
