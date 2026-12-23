#!/bin/bash
# check.sh <built folder> <page> [words on the 404 page]: serves the folder with Apache, the way cPanel does, and asks
#   for a few pages
# check.sh <built folder> <page> --app <missing file> <words>: the same for a site whose index.html answers every page.
#   The missing file has to stay a 404, and Chrome has to find the words on the page once its scripts have run
set -euo pipefail
folder=$(realpath "$1")
page=$2

cat > "$RUNNER_TEMP/site.conf" <<'CONF'
LoadModule rewrite_module modules/mod_rewrite.so
<Directory "/usr/local/apache2/htdocs">
  AllowOverride All
</Directory>
CONF
docker run --rm httpd:2.4 cat /usr/local/apache2/conf/httpd.conf > "$RUNNER_TEMP/httpd.conf"
cat "$RUNNER_TEMP/site.conf" >> "$RUNNER_TEMP/httpd.conf"
chmod -R a+rX "$folder"
docker run --rm -d --name site -p 8080:80 -v "$folder:/usr/local/apache2/htdocs:ro" \
  -v "$RUNNER_TEMP/httpd.conf:/usr/local/apache2/conf/httpd.conf:ro" httpd:2.4 > /dev/null
trap 'docker rm -f site > /dev/null' EXIT
sleep 2

expect() { # expect <status> <path> [text on the page]
  local got
  got=$(curl -s -o "$RUNNER_TEMP/page" -w '%{http_code}' "http://localhost:8080$2")
  if [ "$got" != "$1" ] || ! grep -q "${3:-}" "$RUNNER_TEMP/page"; then
    echo "::error::$2 answered $got, wanted $1 ${3:+with \"$3\"}"
    head -c 600 "$RUNNER_TEMP/page"
    return 1
  fi
  echo "$2 $got"
}

test -f "$folder/.htaccess"
expect 200 / 'cPanel'
expect 200 "$page"
if [ "${3:-}" != --app ]; then
  if [ "${3:-}" != --app ]; then
  if [ "${3:-}" != --app ]; then
  expect 404 /no-such-page "${3:-Page not found}"
  exit
fi

expect 404 "$4"
google-chrome --headless=new --no-sandbox --disable-gpu --virtual-time-budget=20000 --dump-dom \
  "http://localhost:8080$page" > "$RUNNER_TEMP/dom" 2> /dev/null
if ! grep -q "$5" "$RUNNER_TEMP/dom"; then
  echo "::error::Chrome opened $page and did not find \"$5\""
  head -c 1500 "$RUNNER_TEMP/dom"
  exit 1
fi
echo "Chrome found \"$5\" on $page"
  exit
fi

expect 404 "$4"
google-chrome --headless=new --no-sandbox --disable-gpu --virtual-time-budget=20000 --dump-dom \
  "http://localhost:8080$page" > "$RUNNER_TEMP/dom" 2> /dev/null
if ! grep -q "$5" "$RUNNER_TEMP/dom"; then
  echo "::error::Chrome opened $page and did not find \"$5\""
  head -c 1500 "$RUNNER_TEMP/dom"
  exit 1
fi
echo "Chrome found \"$5\" on $page"
  exit
fi

expect 404 "$4"
google-chrome --headless=new --no-sandbox --disable-gpu --virtual-time-budget=20000 --dump-dom \
  "http://localhost:8080$page" > "$RUNNER_TEMP/dom" 2> /dev/null
if ! grep -q "$5" "$RUNNER_TEMP/dom"; then
  echo "::error::Chrome opened $page and did not find \"$5\""
  head -c 1500 "$RUNNER_TEMP/dom"
  exit 1
fi
echo "Chrome found \"$5\" on $page"
