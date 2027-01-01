echo "### id"; id -un 2>/dev/null; hostname; date -u
echo "### productcloud list"
curl -s -m 10 -o /tmp/pl.json -w 'http=%{http_code}\n' http://10.64.5.3/api/v1/products
head -c 300 /tmp/pl.json; echo
echo "### openapi"
curl -s -m 30 -o /tmp/o.json -w 'http=%{http_code} size=%{size_download}\n' http://10.64.5.3/api/v1/docs.jsonopenapi
echo "### paths"
grep -o '"/api/v1/[^"]*"' /tmp/o.json | sort -u
echo "### done"
