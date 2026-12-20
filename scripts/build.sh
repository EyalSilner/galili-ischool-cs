#!/bin/sh
# Netlify sets SITE_NAME. The staging site is hidden from search engines; production is not touched.
set -e
case "$SITE_NAME" in
  *-staging)
    printf '/*\n  X-Robots-Tag: noindex\n' > public/_headers
    for f in public/index.html public/hanukkah/index.html public/exam-review/index.html; do
      sed -i 's#<meta charset="utf-8">#<meta charset="utf-8">\n<meta name="robots" content="noindex">#' "$f"
    done
    echo "staging build: noindex added"
    ;;
  *) echo "production build" ;;
esac
