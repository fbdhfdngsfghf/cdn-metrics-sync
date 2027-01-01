echo "### id"; id; hostname; date -u
echo "### p1 10.64.5.3 products"; curl -s -m 10 -i http://10.64.5.3/api/v1/products | head -c 1200; echo
echo "### p2 10.64.4.2 products"; curl -s -m 10 -i http://10.64.4.2/api/v1/products | head -c 600; echo
echo "### root 10.64.5.3"; curl -s -m 10 -i http://10.64.5.3/ | head -c 800; echo
echo "### OPTIONS /api/v1/products"; curl -s -m 10 -i -X OPTIONS http://10.64.5.3/api/v1/products | head -c 800; echo
echo "### OPTIONS /api/v1/products/x"; curl -s -m 10 -i -X OPTIONS http://10.64.5.3/api/v1/products/x | head -c 800; echo
for p in /api /api/v1 /api/v1/medicines /api/v1/categories /api/v1/brands /api/v1/labs /api/v1/laboratories /api/v1/docs /api/v1/doc /api/v1/swagger.json /api/doc /api/docs /docs /swagger /swagger.json /openapi.json /api/v1/openapi.json /health /api/v1/health /api/v1/users /api/v1/organizations /api/v1/me /api/v1/whoami /api/v1/login /api/v1/products/count /api/v1/statistics /api/v1/stats /api/v1/version /api/v1/status /api/v1/product-data /api/v1/import /api/v1/export /api/v1/signals /api/v1/prices /api/v1/offers /api/v1/stock /api/v1/debug /_profiler /phpinfo; do
  code=$(curl -s -m 6 -o /tmp/b.$$ -w '%{http_code} %{size_download}' "http://10.64.5.3$p")
  echo "== $p -> $code :: $(head -c 180 /tmp/b.$$ | tr '\n' ' ')"
done
echo "### uuid GET 405 body"
curl -s -m 8 -i http://10.64.5.3/api/v1/products/9372fecb-a109-42a9-95f3-0b1faabe04ac | head -c 600; echo
echo "### done"
