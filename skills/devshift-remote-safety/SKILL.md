---
name: devshift-remote-safety
description: "Use when SSH, remote server access, remote Docker logs, or infrastructure diagnostics are involved."
---

# Remote Safety Skill

## SSH policy

- Define your server → `user@host` mapping in a LOCAL, untracked file — never commit it.
- Do not use password login.
- Do not print private keys.
- Do not print secrets from remote files.

## Allowed low-risk remote commands

- hostname
- whoami
- pwd
- docker ps
- docker logs --tail N <container>
- systemctl status <service>
- journalctl -u <service> --no-pager -n N
- df -h

## Blocked remote commands

- rm -rf
- docker compose down
- docker system prune
- reboot
- shutdown
- truncate
- drop database
- git push
