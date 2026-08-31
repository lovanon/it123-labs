# Week 2 – Installing and Configuring Ubuntu Server VM in VirtualBox

**Name:** [Hazel Marie I. Balunsay]
**Block & Yr:** [BSIT - 4B]
**Date:** [Aug. 31, 2026]
**Course:** IT 123 – System Administration and Maintenance

---

## Objective

Install an Ubuntu Server VM in VirtualBox and configure it according to the specifications given in the Laboratory Guide. (Note: The Windows Server VM was not created, per the professor's instruction — only the Ubuntu/Linux Server VM was required.)

---

## Steps Taken

### 1. Downloading the Ubuntu Server ISO

- Visited https://ubuntu.com/download/server
- Initially downloaded **Ubuntu Server 26.04.1 LTS**, but encountered a graphics driver error (`vmugfx` — unsupported hypervisor configuration) when attempting to boot it.
- Discovered that the file downloaded was actually an **Ubuntu Desktop ISO**, not the Server version (identified because the GRUB menu showed "Try or Install Ubuntu" instead of "Try or Install Ubuntu Server").
- Re-downloaded the correct version: **ubuntu-24.04.4-live-server-amd64.iso**, from the "Previous releases" section of the same page.
- Organized the ISO file inside the `it123-labs/VM_ISOs/` folder.

### 2. Creating the Ubuntu Server VM

Created using the VirtualBox New Virtual Machine wizard:

| Setting | Value |
|---|---|
| VM Name | Ubuntu_Server |
| OS Type / Distribution | Linux / Ubuntu (64-bit) |
| ISO Image | ubuntu-24.04.4-live-server-amd64.iso |
| Base Memory (RAM) | 2048 MB |
| Number of CPUs | 2 |
| Disk Size | 30 GB |
| Disk Type | VDI (Dynamically Allocated) |

*(Note: The disk size was initially set to only 8 GB — this was corrected to 30 GB per the guide before finishing VM creation.)*

### 3. Installing Ubuntu Server

- Followed the GRUB boot menu → selected "Try or Install Ubuntu Server"
- Language: English
- OpenSSH Server: Installed (for use in future labs)
- **Issue encountered:** The username "admin" is reserved by the system and could not be used during setup.
- **Solution:** Reinstalled Ubuntu Server and used the username `adminuser` instead, which was accepted by the installer without issue.
- Successfully logged in with the `adminuser@admin:~$` prompt.
- Verified the active username using `whoami`, which returned `adminuser`.

### 5. Network Configuration

- Adapter 1: [NAT / Bridged Adapter — specify which one was used]
- Verified the IP address using `ip a`, also visible on the login screen (e.g., enp0s3 - 10.0.2.15)

### 6. Verification

- Took a screenshot of the successful login screen.
- Used `lscpu` and `free -h` to verify CPU and RAM allocation.
- Used `whoami` to confirm the current username was "admin".

---

## Issues Encountered and Solutions

| Issue | Solution |
|---|---|
| WSL update prompt kept appearing | Ran `wsl --update` in PowerShell as Administrator, followed by `wsl --shutdown` |
| VM showed a black screen after starting | Waited, then clicked inside the VM window and pressed Enter to trigger the display |
| `vmugfx` graphics driver error | Discovered the wrong ISO had been downloaded (Desktop instead of Server); downloaded the correct Server ISO |
| "admin" username reserved by installer | Reinstalled and used "adminuser" instead |

---

## Summary of VM Configuration (Final)

- **VM Name:** Ubuntu_Server
- **OS:** Ubuntu 24.04.4 LTS (64-bit)
- **RAM:** 2048 MB
- **CPU:** 2 Cores
- **Storage:** 30 GB (VDI, Dynamically Allocated)
- **Network:** [NAT/Bridged]
- **Username:** adminuser

---

## Screenshots

*(Reference the image files stored in the Week2/screenshots/ folder)*

1. `01_iso_download.png` – Ubuntu Server download page
2. `02_vm_settings.png` – VM creation settings (RAM, CPU, disk)
3. `03_grub_menu.png` – GRUB boot menu of the correct Server ISO
4. `04_successful_login.png` – Successful login to Ubuntu Server
5. `05_username_verified.png` – Verification of the "adminuser" username via `whoami`