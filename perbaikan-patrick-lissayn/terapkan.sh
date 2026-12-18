#!/usr/bin/env bash
# Memasang perbaikan transkrip Patrick Lissayn ke proyek Arabitoon (kartun-arab) lalu deploy.
# Pakai:  ./terapkan.sh /jalur/ke/proyek [--tanpa-deploy]
set -euo pipefail
proyek="${1:-}"; [ -n "$proyek" ] && [ -d "$proyek" ] || { echo "Pakai: $0 /jalur/ke/proyek [--tanpa-deploy]"; exit 1; }
sini="$(cd "$(dirname "$0")" && pwd)"
tanpa=0; [ "${2:-}" = "--tanpa-deploy" ] && tanpa=1

# Hash file perbaikan (harus cocok sebelum dipasang)
declare -A sha=(
  [0]="$(sha1sum "$sini/spongebob-patrick-lissayn.0.json" | cut -d' ' -f1)"
  [1]="$(sha1sum "$sini/spongebob-patrick-lissayn.1.json" | cut -d' ' -f1)"
)
for i in 0 1; do python3 -c "import json,sys;d=json.load(open(sys.argv[1]));assert len(d['sentences'])>0" "$sini/spongebob-patrick-lissayn.$i.json" || { echo "JSON rusak: bagian $i"; exit 1; }; done

# Cari folder data (public/data) di proyek
tujuan="$(find "$proyek" -path '*/node_modules' -prune -o -type f -name 'spongebob-patrick-lissayn.0.json' -print | head -n1 | xargs -r dirname)"
[ -n "$tujuan" ] || { echo "Tidak menemukan spongebob-patrick-lissayn.0.json di $proyek"; exit 1; }
echo "Folder data: $tujuan"

mkdir -p "$sini/cadangan-asli"   # cadangan disimpan di luar proyek agar tidak ikut ter-deploy
for i in 0 1; do
  f="$tujuan/spongebob-patrick-lissayn.$i.json"
  [ -f "$f" ] && [ ! -f "$sini/cadangan-asli/spongebob-patrick-lissayn.$i.json" ] && cp "$f" "$sini/cadangan-asli/"
  cp "$sini/spongebob-patrick-lissayn.$i.json" "$f"
  [ "$(sha1sum "$f" | cut -d' ' -f1)" = "${sha[$i]}" ] || { echo "Salinan bagian $i tidak cocok"; exit 1; }
done
echo "Terpasang. Cadangan file lama: $sini/cadangan-asli/"
if [ "$tanpa" = 1 ]; then echo "Lewati deploy (--tanpa-deploy)."; exit 0; fi
command -v vercel >/dev/null || { echo "Perintah 'vercel' tidak ada. Pasang: npm i -g vercel, lalu jalankan 'vercel --prod' dari folder proyek."; exit 1; }
cd "$proyek" && vercel --prod
