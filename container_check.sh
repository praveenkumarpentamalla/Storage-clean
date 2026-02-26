# Container 1: SMR.front_end-container (Next.js v15.1.6 - VERY VULNERABLE)
echo "=== CHECKING SMR.front_end-container ==="
docker exec SMR.front_end-container sh -c '
  echo "1. Current directory and files:";
  pwd && ls -la;
  echo "2. Next.js version:";
  npm list next 2>/dev/null || echo "Next not found via npm";
  echo "3. Check for any running bash/shell sessions:";
  ps aux | grep -E "(bash|sh|zsh)";
  echo "4. Check /tmp for droppers:";
  ls -la /tmp/ | grep -E "\.(sh|py|js|elf)";
'

# Container 2: a_nfame.front_end-container
echo "=== CHECKING a_nfame.front_end-container ==="
docker exec a_nfame.front_end-container npm list next 2>/dev/null

# Container 3: musaddilal.front_end-container  
echo "=== CHECKING musaddilal.front_end-container ==="
docker exec musaddilal.front_end-container npm list next 2>/dev/null
