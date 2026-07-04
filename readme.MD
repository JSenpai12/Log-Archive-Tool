# Log Archive Tool

A simple Bash script that compresses `/var/log` into a timestamped `.tar.gz` archive and keeps a running log of each archive created.

## About

Log files can pile up quickly on a Linux system and take up meaningful disk space over time. This tool provides a quick, repeatable way to snapshot the current state of `/var/log` into a single compressed archive, without modifying or deleting the original logs.

It's a small personal/portfolio project built to practice core Bash scripting concepts, including:
- Conditional statements and permission checks
- Working with file paths, symlinks, and the `PATH` environment variable
- Compressing files with `tar`
- Timestamping output with `date`
- Logging script activity to a file

## Requirements

- Linux system (tested on Ubuntu)
- Bash shell
- `tar` (pre-installed on virtually all Linux distros)
- Root/sudo privileges (required to read all files under `/var/log`)

## Installation

1. Clone or copy this project to your home directory:
   ```bash
   git clone <your-repo-url> ~/Log_Archive_Tool
   ```

2. Make the script executable:
   ```bash
   chmod +x ~/Log_Archive_Tool/log_archive_script.sh
   ```

3. Create a symlink so the tool can be run as a normal command from anywhere.

   For your own user:
   ```bash
   mkdir -p ~/bin
   ln -s ~/Log_Archive_Tool/log_archive_script.sh ~/bin/log_archive
   ```
   Make sure `~/bin` is in your PATH (add to `~/.bashrc` or `~/.zshrc` if not):
   ```bash
   export PATH="$HOME/bin:$PATH"
   source ~/.bashrc
   ```

   For root (needed since the script requires sudo to run):
   ```bash
   sudo ln -s ~/Log_Archive_Tool/log_archive_script.sh /usr/local/bin/log_archive
   ```

## Usage

Run the tool with `sudo`, since it needs elevated permissions to read all files in `/var/log`:

```bash
sudo log_archive
```

Each run will:
1. Verify you have root privileges (exits with an error if not).
2. Create the `log_archives/` output folder inside the project directory, if it doesn't already exist.
3. Compress `/var/log` into a timestamped archive.
4. Append a record of the archive to `archive.log`.

## Example Output

```
$ sudo log_archive
Folder Created: /home/jhon-mekier/Log_Archive_Tool/log_archives
tar: Removing leading `/' from member names
/var/log/
/var/log/syslog
/var/log/auth.log
...
Hello, World
```

Resulting files:

```
Log_Archive_Tool/
└── log_archives/
    ├── logs_archive_20260704_190500.tar.gz
    └── archive.log
```

Example `archive.log` contents:

```
Archive Filename: logs_archive_20260704_190500.tar.gz | Date: 07/04/2026 | Time: 19:05:00
Archive Filename: logs_archive_20260704_193210.tar.gz | Date: 07/04/2026 | Time: 19:32:10
```

## Notes

- Archiving does **not** delete or modify the original logs in `/var/log` — it only reads them to build the compressed archive.
- Some files under `/var/log` (e.g. `boot.log`, `btmp`, `gdm3`, `sssd`) may be skipped with a "Permission denied" message even when run with `sudo`-level `tar`, depending on system configuration — this does not stop the archive from being created.