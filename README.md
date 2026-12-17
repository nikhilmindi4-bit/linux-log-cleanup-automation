# Linux log cleanup

Preview and optionally delete regular `*.log` files last modified at least seven days ago. The script checks only the selected directory. It skips nested files and symbolic links.

## Try it safely

Requires Bash, GNU find and GNU coreutils on Linux. Run the included test in a temporary directory first.

```bash
bash test_cleanup.sh
bash log_cleanup.sh /var/log/myapp
```

Replace the sample path with a dedicated, trusted directory of inactive logs. Check the preview and your retention requirements before deleting files. Deletion is permanent and the script recalculates the cutoff on each run.

```bash
bash log_cleanup.sh /var/log/myapp --delete
```

Use the least privileged account that can manage these files. The script reports each deletion on standard output and returns a nonzero status on errors. For active system logs, use logrotate.
