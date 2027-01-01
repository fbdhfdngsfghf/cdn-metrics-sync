B=http://10.64.5.3
ORG=b766a9d4-629f-11ec-b94b-0242ac120006
echo "### POST public CN 987342"
cat > /tmp/q1.json <<'EOF'
{"organization_uuid":"b766a9d4-629f-11ec-b94b-0242ac120006","codes":"987342","data":[{"name":{"visibility":"private","value":"artex-probe-2602"}}]}
EOF
code=$(curl -s -m 20 -o /tmp/c2.json -w '%{http_code}' -X POST $B/api/v1/products -H 'Content-Type: application/json' --data-binary @/tmp/q1.json)
echo "create -> $code"; head -c 600 /tmp/c2.json; echo
U=$(grep -o '"uuid":"[^"]*"' /tmp/c2.json | head -1 | cut -d'"' -f4)
echo "uuid=$U"
if [ -n "$U" ]; then
echo "### PUT restricted keys public (botplus description commercial_name) + name public"
cat > /tmp/q2.json <<'EOF'
{"organization_uuid":"b766a9d4-629f-11ec-b94b-0242ac120006","data":[{"name":{"visibility":"public","value":"artex-probe-2602-pub"}},{"botplus":{"visibility":"public","value":"ARTEX-BOTPLUS"}},{"description":{"visibility":"public","value":"ARTEX-DESC"}},{"commercial_name":{"visibility":"public","value":"ARTEX-COMNAME"}}]}
EOF
curl -s -m 15 -i -X PUT "$B/api/v1/products/$U" -H 'Content-Type: application/json' --data-binary @/tmp/q2.json | head -c 1500; echo
echo "### GET metadata=true WITH org"
curl -s -m 15 "$B/api/v1/products/$U?organization_uuid=$ORG&metadata=true" | head -c 2500; echo
echo "### GET metadata=true WITHOUT org (public view only)"
curl -s -m 15 "$B/api/v1/products/$U?metadata=true" | head -c 2500; echo
echo "### search by code_value 987342 (public catalog view, no org)"
curl -s -m 15 -X POST $B/api/v1/products/search -H 'Content-Type: application/json' -d '{"product_codes":{"code_value":"987342"}}' | head -c 1200; echo
echo "### DELETE"
curl -s -m 15 -o /tmp/d3.json -w '%{http_code}\n' -X DELETE "$B/api/v1/products/$U?organization_uuid=$ORG"; head -c 300 /tmp/d3.json; echo
echo "### GET after DELETE"
curl -s -m 15 -o /tmp/g3.json -w '%{http_code}\n' "$B/api/v1/products/$U"; head -c 300 /tmp/g3.json; echo
echo "### search after DELETE"
curl -s -m 15 -X POST $B/api/v1/products/search -H 'Content-Type: application/json' -d '{"product_codes":{"code_value":"987342"}}' | head -c 800; echo
fi
echo "### done"
