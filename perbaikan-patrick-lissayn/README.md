# Perbaikan transkrip Patrick Lissayn (Asuransi Jiwa dan Celana Panjang)

Dua file ini menggantikan file data di aplikasi Arabitoon:

- `spongebob-patrick-lissayn.0.json` -> `src/public/data/spongebob-patrick-lissayn.0.json`
- `spongebob-patrick-lissayn.1.json` -> `src/public/data/spongebob-patrick-lissayn.1.json`

Lalu deploy ulang project Vercel `kartun-arab`. Struktur file sama dengan aslinya (`dataParts: 2`, tidak ada patch untuk video ini).
Total kalimat: 150 -> 160.

## Yang diubah
1. Kalimat #17-#27 (dulu 11x "سَيْطَرَةٌ عَلَى الْحَيَاةِ") diganti 12 kalimat sesuai audio, detik 82-123.
2. Ditambahkan 9 kalimat yang hilang: detik 342-348 (3 kalimat) dan 377-392 (6 kalimat).

## Perlu didengar manual oleh penutur Arab sebelum deploy
Teks dibuat dari pengenalan suara otomatis, jadi bagian ini tidak pasti:
- 97,6 s: "تُؤْذِيَانِ بَعْضَكُمَا" (hasil pengenal: "تؤذيني بعضكما").
- 101,3 s: kalimat terpotong "لَنْ تَحْدُثَ أَيُّ...".
- 113,1 s: "دَوْرِي" (Giliranku), bisa jadi kata lain.
- 110,1 s: ada bunyi yang tidak terbaca ("أنكبوت") dan tidak dimasukkan.
- 391,1 s: nama setelah "يا مِسْتَرْ" tidak jelas (hasil pengenal: "صلق"), ditulis "...".
- 339,5-340,5 s: dua kata tidak terbaca ("ركبتاي / طويل"?), tidak dimasukkan.
- Terjemahan Indonesia dibuat dari teks Arab ini, bukan dari subtitel resmi.

Kemungkinan masih ada dialog terlewat di detik 457, 557-560, 575-585 (belum ditambahkan).

## Cara memasang dan deploy
Dari mesin yang punya proyek `kartun-arab` dan Vercel CLI yang sudah login:

```bash
./terapkan.sh /jalur/ke/proyek-kartun-arab        # salin 2 file data lalu `vercel --prod`
./terapkan.sh /jalur/ke/proyek-kartun-arab --tanpa-deploy   # hanya salin
```
Skrip mencari `spongebob-patrick-lissayn.0.json` di proyek, menyimpan cadangan file lama di `cadangan-asli/` (di luar proyek),
mengecek hash salinan, lalu deploy. Bila ada masalah, `vercel rollback` atau salin kembali file dari `cadangan-asli/`.
