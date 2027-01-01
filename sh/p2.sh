echo "### bins"; command -v python3; command -v jq; command -v php; command -v nc
echo "### PATHS"
grep -o '\\/api\\/v1\\/[^"]*' /tmp/o.json | sort -u
echo "### JSON_START"
cat /tmp/o.json
echo ""
echo "### JSON_END"
