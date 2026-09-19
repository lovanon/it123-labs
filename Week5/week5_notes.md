# Week 5 – System Initialization and Service Management

## Part 1: Boot Process

- `systemctl get-default` — checks current boot target. 
    Result: `graphical.target` (not the expected `multi-user.target`), indicating a GUI/desktop environment is installed on this VM.
- `systemctl list-units --type=target` — lists all active systemd targets (basic, multi-user, graphical, network, etc.)
- `sudo systemctl isolate rescue.target` — switches to rescue/maintenance mode (single-user). System displayed a prompt with options: press Enter for maintenance shell, or Ctrl-D to continue normal bootup.
- Returned to normal operation via Ctrl-D (or by logging into the rescue shell and running `systemctl isolate multi-user.target`).
- `sudo passwd -l root` — locks the root account (disables password-based login).
- `sudo passwd -S root` — verifies lock status. Output `root L ...` confirms the account is locked (`L` = locked).

## Part 2: Service Management

- `systemctl list-units --type=service --state=running` — lists all currently running services (15 units on this system).
- `systemctl status ssh` — checks detailed status of the SSH service (loaded, active/inactive, recent log lines).
- `sudo systemctl start ssh` / `stop` / `restart` — controls the running state of the service.
- `sudo systemctl enable ssh` — creates symlinks so the service starts at boot; verified with `systemctl is-enabled ssh` → `enabled`.
- `sudo systemctl disable ssh` — removes those symlinks; verified with `systemctl is-enabled ssh` → `disabled`.
- **Observation:** Disabling `ssh.service` still leaves `ssh.socket` active — this is systemd's socket activation, which keeps the port listening and can start the service on-demand even when the service itself is disabled.

## Part 3: Troubleshooting

- `sudo systemctl stop ssh` — simulated a failed/stopped service.
- `systemctl status ssh` — confirmed `Active: inactive (dead)`.
- `journalctl -u ssh` — reviewed the service's log history, showing the full sequence of start/stop/restart events with timestamps.
- `sudo systemctl start ssh` — restarted the service to resolve the simulated failure.

## Part 5: Student Exercise — Apache2 vs vsftpd

**Scenario:** Apache2 must always run after boot; vsftpd should only run when manually started.

- `sudo apt update && sudo apt install apache2 vsftpd -y` — installed both services.
- `sudo systemctl enable apache2` — ensures Apache starts automatically at boot.
- `sudo systemctl disable vsftpd` — ensures vsftpd does not start automatically, but can still be started manually when needed.
- Verified before reboot:
  - `systemctl is-enabled apache2` → `enabled`
  - `systemctl is-enabled vsftpd` → `disabled`
- Rebooted the VM (`sudo reboot`) and re-ran the same checks:
  - `systemctl is-enabled apache2` → `enabled` ✓
  - `systemctl is-enabled vsftpd` → `disabled` ✓
- Confirms the configuration persists correctly across a reboot.



## Reflection

Working through this lab clarified how systemd manages the boot process through targets rather than the older SysV runlevels, and how service states (enabled/disabled vs. active/inactive) are two independent concepts — a service can be enabled but not currently running, or running but not enabled to start at boot. The socket activation behavior with `ssh.socket` was a good example of how systemd can keep a service "on standby" even after it's been explicitly disabled. This is directly applicable to real-world server administration, where controlling which services persist across reboots (like a web server that must always be up) versus which should only run on-demand (like an FTP service used occasionally) is a common security and resource-management practice.