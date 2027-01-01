B=http://10.64.5.3
ORG=b766a9d4-629f-11ec-b94b-0242ac120006
echo "### list"
curl -s -m 15 "$B/api/v1/products" -o /tmp/l.json -w 'http=%{http_code} size=%{size_download}\n'
echo "### created_by uniq"
grep -o '"created_by":"[^"]*"' /tmp/l.json | sort | uniq -c
U=$(grep -o '"uuid":"[^"]*"' /tmp/l.json | head -1 | cut -d'"' -f4)
echo "uuid=$U"
echo "### metadata WITH org"
curl -s -m 15 "$B/api/v1/products/$U?organization_uuid=$ORG&metadata=true" -o /tmp/m1.json -w 'http=%{http_code} size=%{size_download}\n'
head -c 5000 /tmp/m1.json; echo
echo "### metadata WITHOUT org (public)"
curl -s -m 15 "$B/api/v1/products/$U?metadata=true" -o /tmp/m2.json -w 'http=%{http_code} size=%{size_download}\n'
head -c 2000 /tmp/m2.json; echo
echo "### search name %"
curl -s -m 20 -X POST "$B/api/v1/products/search" -H 'Content-Type: application/json' -d '{"product_data":{"name":"%"}}' -o /tmp/s1.json -w 'http=%{http_code} size=%{size_download}\n'
head -c 1500 /tmp/s1.json; echo
echo "### query with org"
curl -s -m 20 -X POST "$B/api/v1/products/query?organization_uuid=$ORG" -H 'Content-Type: application/json' -d '{"q":"paracetamol","limit":3,"fields":"compact"}' -o /tmp/q1.json -w 'http=%{http_code} size=%{size_download}\n'
head -c 2500 /tmp/q1.json; echo
echo "### query WITHOUT org"
curl -s -m 20 -X POST "$B/api/v1/products/query" -H 'Content-Type: application/json' -d '{"q":"paracetamol","limit":3,"fields":"compact"}' -o /tmp/q2.json -w 'http=%{http_code} size=%{size_download}\n'
head -c 2500 /tmp/q2.json; echo
echo "### done"
