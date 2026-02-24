Here is your **clean, complete Markdown guide** with a few important missing steps added (safety checks, analysis commands, and prevention).

You can copy-paste directly.

---

````markdown
# 🚀 Free Up Disk Space on Linux Server (Docker Heavy Usage)

## 📊 Step 1 — Check Overall Disk Usage

```bash
df -h
````

Check which partition is full.

---

## 📊 Step 2 — Find Large Directories

### Root level

```bash
sudo du -h --max-depth=1 /
```

### Inside /var (usually biggest)

```bash
sudo du -h --max-depth=1 /var
```

### Inside Docker data

```bash
sudo du -h --max-depth=1 /var/lib/docker
```

---

## 🔍 Step 3 — Check Docker Usage (IMPORTANT)

```bash
docker system df
```

This shows:

* Images size
* Containers size
* Local volumes
* Build cache

✅ **Always check before deleting**

---

# 🧹 Docker Cleanup

## ✅ Remove Stopped Containers (SAFE)

```bash
docker container prune -f
```

✔ removes only stopped containers
✔ running containers unaffected

---

## ✅ Remove Unused Images

```bash
docker image prune -a -f
```

⚠️ removes images not used by any container

---

## ✅ Remove Build Cache (Often Huge)

```bash
docker builder prune -a -f
```

---

## ✅ Check Volumes Before Deleting

```bash
docker volume ls
```

⚠️ Make sure no important DB volume is unused.

---

## ✅ Remove Unused Volumes

```bash
docker volume prune -f
```

---

## 🔥 One-Shot Deep Cleanup (OPTIONAL)

Use only if you understand impact:

```bash
docker system prune -a --volumes -f
```

This removes:

* stopped containers
* unused images
* unused networks
* build cache
* unused volumes

⚠️ **Be careful in production**

---

# 📦 Container Logs Cleanup (VERY IMPORTANT)

Docker logs often fill disks silently.

## 🔍 Find Largest Logs

```bash
sudo find /var/lib/docker/containers -name "*-json.log" -exec du -h {} + | sort -rh | head
```

---

## 🧹 Truncate All Container Logs (SAFE)

```bash
sudo truncate -s 0 /var/lib/docker/containers/*/*-json.log
```

✔ frees space immediately
✔ containers keep running

---

# 🧠 Extra Checks (Often Missed)

## Check journal logs

```bash
sudo journalctl --disk-usage
```

### Clean old journal logs

```bash
sudo journalctl --vacuum-time=7d
```

---

## Clean APT cache (Ubuntu/Debian)

```bash
sudo apt-get clean
sudo apt-get autoremove -y
```

---

## Check Snap packages (if using snap)

```bash
snap list --all
```

Remove old revisions:

```bash
sudo snap set system refresh.retain=2
```

---

# 🛡️ Prevent Future Disk Full (Recommended)

## Enable Docker Log Rotation

Edit daemon config:

```bash
sudo nano /etc/docker/daemon.json
```

Add:

```json
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "100m",
    "max-file": "3"
  }
}
```

Restart Docker:

```bash
sudo systemctl restart docker
```

✅ prevents logs from growing forever

---

# ✅ Final Verification

```bash
df -h
```

You should see free space increased 🎉

---

# 🚨 Pro Tips

* Run cleanup weekly via cron
* Monitor `/var/lib/docker`
* Always check volumes before pruning
* Logs are usually the silent killer

---

**Expected recovery:** typically 10–20 GB on Docker hosts

```

---

✅ If you want, I can next give you:

- 🔄 automatic cron cleanup script  
- 📊 command to find top 20 biggest files  
- 🚨 production-safe cleanup version  

Just say 👍
```
