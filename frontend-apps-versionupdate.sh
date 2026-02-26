#!/bin/bash
echo "=== UPDATING ALL NEXT.JS CONTAINERS ==="

CONTAINERS=(
  "SMR.front_end-container"
  "a_nfame.front_end-container" 
  "musaddilal.front_end-container"
  "designmatcher.front_end-container"
  "crm.front_end-container"
)

for CONTAINER in "${CONTAINERS[@]}"; do
  echo ""
  echo "=== Processing: $CONTAINER ==="
  
  # 1. Check current version
  echo "Old version:"
  docker exec $CONTAINER npm list next 2>/dev/null | grep next || echo "Not a Next.js app"
  
  # 2. Update Next.js
  echo "Updating..."
  docker exec $CONTAINER sh -c 'cd /app && npm install next@latest --save 2>/dev/null' \
    && echo "✓ Updated successfully" \
    || echo "✗ Failed to update"
    
  # 3. Check new version  
  echo "New version:"
  docker exec $CONTAINER npm list next 2>/dev/null | grep next || echo "Not found"
done

echo ""
echo "=== UPDATE COMPLETE ==="
