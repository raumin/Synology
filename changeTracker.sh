find /volume1/@download -type f -name "*.torrent" \﻿
  -exec sh -c '
    f="$1"
    # remplace seulement le début de l’URL (préfixe), le reste (/.../announce) est conservé
    /volume1/@appstore/transmission/bin/transmission-edit -r "http://tracker.old" "http://tracker.new" "$f" && \
    chmod 644 "$f" && \
    chown DownloadStation:DownloadStation "$f" && \
    echo "OK: $f"
  ' _ {} \;
