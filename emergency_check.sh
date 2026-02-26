#!/bin/bash
echo "=== EMERGENCY SYSTEM DIAGNOSTIC SCRIPT ==="
echo "Run Time: $(date)"
echo ""

echo "1. ACTIVE NETWORK CONNECTIONS:"
sudo netstat -tunap | grep -E "(ESTABLISHED|LISTEN)"
echo ""

echo "2. SUSPICIOUS FILES IN /tmp AND /dev:"
sudo ls -la /tmp/ /dev/ | grep -E "\.(sh|py|elf|so)$"
echo ""

echo "3. RECENTLY MODIFIED SYSTEM BINARIES:"
sudo find /usr/bin /usr/sbin /bin /sbin -type f -mtime -7 2>/dev/null
echo ""

echo "4. ALL RUNNING DOCKER CONTAINERS:"
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"
echo ""

echo "5. CHECKING FOR KNOWN MALWARE INDICATORS:"
sudo find / -name "*xmrig*" -o -name "*minerd*" -o -name "*.system3d" -o -name "*fghgf*" 2>/dev/null
echo ""

echo "=== DIAGNOSTIC COMPLETE ==="
