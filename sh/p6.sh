echo alive; hostname; date -u; curl -s -m 8 -o /dev/null -w 'pc=%{http_code}\n' http://10.64.5.3/api/v1/products
