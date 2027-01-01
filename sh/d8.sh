B=http://10.64.5.3
ORG=b766a9d4-629f-11ec-b94b-0242ac120006
echo "### id"; id -un 2>/dev/null | head -1; hostname
cat > /tmp/p1.json <<'EOF'
{"organization_uuid":"b766a9d4-629f-11ec-b94b-0242ac120006","private_codes":{"GIF":"ARX7Q2"},"data":[{"name":{"visibility":"private","value":"artex-probe-2601"}}]}
EOF
echo "### POST private_codes"
code=$(curl -s -m 20 -o /tmp/c.json -w '%{http_code}' -X POST $B/api/v1/products -H 'Content-Type: application/json' --data-binary @/tmp/p1.json)
echo "create_private -> $code"; head -c 1500 /tmp/c.json; echo
if [ "$code" != "201" ]; then
cat > /tmp/p2.json <<'EOF'
{"organization_uuid":"b766a9d4-629f-11ec-b94b-0242ac120006","codes":"987341","data":[{"name":{"visibility":"private","value":"artex-probe-2601"}}]}
EOF
echo "### POST public CN 987341"
code=$(curl -s -m 20 -o /tmp/c.json -w '%{http_code}' -X POST $B/api/v1/products -H 'Content-Type: application/json' --data-binary @/tmp/p2.json)
echo "create_public -> $code"; head -c 1500 /tmp/c.json; echo
fi
U=$(grep -o '"uuid":"[^"]*"' /tmp/c.json | head -1 | cut -d'"' -f4)
echo "uuid=$U"
if [ -n "$U" ]; then
  echo "### GET created"
  curl -s -m 15 -i "$B/api/v1/products/$U?organization_uuid=$ORG" | head -c 1500; echo
  echo "### PUT update name + try restricted key botplus public"
  cat > /tmp/pu.json <<'EOF'
{"organization_uuid":"b766a9d4-629f-11ec-b94b-0242ac120006","data":[{"name":{"visibility":"private","value":"artex-probe-2601-updated"}},{"botplus":{"visibility":"public","value":"artex-probe"}}]}
EOF
  curl -s -m 15 -i -X PUT "$B/api/v1/products/$U" -H 'Content-Type: application/json' --data-binary @/tmp/pu.json | head -c 1500; echo
  echo "### GET after PUT"
  curl -s -m 15 "$B/api/v1/products/$U?organization_uuid=$ORG" | head -c 1200; echo
  echo "### DELETE"
  curl -s -m 15 -i -X DELETE "$B/api/v1/products/$U?organization_uuid=$ORG" | head -c 800; echo
  echo "### GET after DELETE (expect 404)"
  curl -s -m 15 -i "$B/api/v1/products/$U?organization_uuid=$ORG" | head -c 500; echo
  echo "### re-DELETE idempotency (expect 404)"
  curl -s -m 15 -o /tmp/d2.json -w '%{http_code}\n' -X DELETE "$B/api/v1/products/$U?organization_uuid=$ORG"; head -c 300 /tmp/d2.json; echo
fi
echo "### done"
