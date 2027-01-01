B=http://10.64.5.3
FED=b766a9d4-629f-11ec-b94b-0242ac120006
ACT=fc89b3fd-f09f-455a-895a-19d4f28a592c
ICO=d072e100-a7bb-4f1b-b440-0cd8f167c8ba
U=9372fecb-a109-42a9-95f3-0b1faabe04ac
for NAME in FED ACT ICO NONE; do
  case $NAME in
    FED) ORG=$FED;; ACT) ORG=$ACT;; ICO) ORG=$ICO;; NONE) ORG="";;
  esac
  echo "===== VIEW $NAME"
  curl -s -m 15 "$B/api/v1/products/$U?organization_uuid=$ORG&metadata=true" -o /tmp/v_$NAME.json -w 'http=%{http_code} size=%{size_download}\n'
  echo "-- keys:"; grep -o '"key":"[^"]*"' /tmp/v_$NAME.json | cut -d'"' -f4 | tr '\n' ' '; echo
  echo "-- price-ish:"; grep -oE '"(pvp|pvl|price|precio[^"]*)":\{?"?[^,}]{0,60}' /tmp/v_$NAME.json | head -8
  echo "-- first 400:"; head -c 400 /tmp/v_$NAME.json; echo
done
echo "===== QUERY per org"
for NAME in FED ACT ICO; do
  case $NAME in FED) ORG=$FED;; ACT) ORG=$ACT;; ICO) ORG=$ICO;; esac
  echo "--- $NAME"
  curl -s -m 20 -X POST "$B/api/v1/products/query?organization_uuid=$ORG" -H 'Content-Type: application/json' -d '{"q":"paracetamol","limit":2,"fields":"compact"}' -w '\n[HTTP=%{http_code}]\n' | head -c 1200
done
echo "### done"
