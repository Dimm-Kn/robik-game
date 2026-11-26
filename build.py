#!/usr/bin/env python3
"""Собирает play.html — один файл со встроенными картинками и музыкой."""
import base64, pathlib, re
root = pathlib.Path(__file__).parent
MIME = {".jpg": "image/jpeg", ".png": "image/png", ".mp3": "audio/mpeg"}
def uri(m):
    p = root / m.group(1)
    return "'data:%s;base64,%s'" % (MIME[p.suffix], base64.b64encode(p.read_bytes()).decode())
src = (root / "index.html").read_text(encoding="utf-8")
out, n = re.subn(r"'(assets/[a-z0-9/]+\.(?:png|jpg|mp3))'", uri, src)
(root / "play.html").write_text(out, encoding="utf-8")
print(f"play.html: встроено файлов {n}, размер {len(out) // 1024} КБ")
