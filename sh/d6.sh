B=http://10.64.5.3
echo "### docs full"
curl -s -m 10 "$B/api/v1/docs" | head -c 4000; echo
echo "### docs variants"
for p in /api/v1/docs.jsonopenapi /api/v1/docs.jsonld /api/v1/docs.yaml /api/v1/docs.json; do
  echo "-- $p $(curl -s -m 8 -o /tmp/d.$$ -w '%{http_code} %{size_download}' $B$p)"; head -c 300 /tmp/d.$$; echo
done
echo "### one product full"
curl -s -m 10 "$B/api/v1/products/9372fecb-a109-42a9-95f3-0b1faabe04ac" | head -c 4000; echo
echo "### products list page2"
curl -s -m 10 "$B/api/v1/products?page=2" | head -c 800; echo
echo "### products headers"
curl -s -m 10 -i "$B/api/v1/products" | head -c 600; echo
echo "### 404 route listing try unknown /api/v1/xyz"
curl -s -m 8 "$B/api/v1/xyzabc" | head -c 300; echo
echo "### done"
