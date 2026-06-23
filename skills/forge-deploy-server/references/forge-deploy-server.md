# Forge Deploy Server Scan

Use this checklist when investigating a remote Forge server after a broken page, deploy, or 5xx.

## Scan order

1. Confirm target host, app name, and release or branch.
2. Verify SSH lands on the expected machine.
3. Check host pressure:
   - `uptime`
   - `df -h`
   - `free -m`
4. Check process manager:
   - `pm2 ls`
   - `systemctl status <service>`
   - `docker ps`
5. Check app logs:
   - `pm2 logs --lines 100`
   - `journalctl -u <service> -n 100 --no-pager`
   - Nginx error/access logs
6. Check config:
   - env file exists
   - required keys are present in the running process
   - do not print secret values
7. Check dependencies:
   - database connection
   - tunnel/socket if used
   - local health endpoint
8. Check one public page/API that should be healthy.

## Reading the result

- If the process is down, focus on restart or crash evidence.
- If the process is up but public traffic fails, focus on Nginx, reverse proxy, and app binding.
- If the app is up but features fail, focus on env loading and downstream dependencies.
- If DB or key access is missing, the symptom is usually upstream of the page failure.

## What to report

- host and service checked
- what is healthy
- what is broken
- the most likely cause
- the next read-only confirmation step
