# Laporan cek transkrip 7 video SpongeBob (Arabitoon)

Metode: data transkrip dari aplikasi dibandingkan dengan transkrip ulang audio (Whisper large-v3-turbo, bahasa Arab).
Whisper tidak sempurna pada dubbing kartun, jadi selisih kecil per kata tidak dianggap salah.
Terjemahan Indonesia tidak dicek terhadap suara. Audio memakai file dari Drive (durasi persis sama dengan data aplikasi).
Kalimat <3 kata tidak dihitung dalam persentase.

| # | Video | Kalimat | Cocok >=0.75 | Rata-rata | Status |
|---|---|---|---|---|---|
| 1 | Balap Siput (wada-krabi-bati) | 196 | 139/150 | 0.93 | Baik, 4 kalimat dicek ulang |
| 2 | Bintang Karate (mushkilat-krusty-krab) | 96 | 81/89 | 0.92 | Baik |
| 3 | Membersihkan Gedung Kantor (yatbukh-kulla-shay) | 81 | 40/51 | 0.83 | Ada dialog yang kemungkinan terlewat |
| 4 | Hantu Plankton (shafiq-wazhifa-jadida) | 86 | 43/61 | 0.75 | Bagian 312-335 s tidak bisa diverifikasi |
| 5 | Mesin Hantu Plankton (azya-habbar) | 102 | 63/75 | 0.88 | Baik, beberapa celah |
| 6 | Asuransi Jiwa (patrick-lissayn) | 150 | 94/111 | 0.89 | **Ada kesalahan nyata** |
| 7 | Menjual Cokelat (shokolata) | 205 | 128/142 | - | Baik (diperiksa lebih awal, audio dari host aplikasi) |

## Terkonfirmasi salah (Patrick Lissayn)
- Kalimat #17-#27 (82-117 s) semuanya berisi "سَيْطَرَةٌ عَلَى الْحَيَاةِ" / "Menguasai kehidupan!" (11 kali).
  Audio berbeda tiap kalimat, mis. "توقف توقف", "قلتما إنكما سوف تؤذيني بعضكما", "لم تؤذه فقط بل جعلته يختفي",
  "دوري", "أفقد توازني", "لقد نجوت من سقطة مميتة". Teks Arab dan terjemahannya perlu diganti.
- Dialog terdengar tapi tidak ada di app:
  - 340.8-348.3: "لا يجب أن تسير وأنت مرتعش / امنح نفسك راحة / انضم لقوات البنطال"
  - 378-392.4: "معذرة يا سيدي / هذا الباب للموظفين / ... ستتولى الخزينة اليوم / إلى المطبخ يا سيد ... / وأبدأ في الطهو / لكن يا مستر ..."

## Kemungkinan terlewat (satu kali pengenalan suara, perlu didengar manual)
- Yatbukh: 64-69 s, 146-153 s, 172-181 s ("لا قطعة ثاني متشابهتان"), 255-265 s, 409-418 s, 529-531 s.
- Azya: 110-114 s, 118-121 s, 228-232 s. Kalimat 73.6-91.2 s hanya terdengar "كأنني رأيت شبحا" dalam rentang 17 detik.
- Patrick: 457.5 s, 557-560 s, 574.9-584.6 s.
- Shafiq: 110-114 s, 283-290 s, 391-396 s.

## Tidak bisa diverifikasi (audio berupa musik/suara non-ucapan, Whisper tidak menghasilkan teks)
- Shafiq #36-#41 (312-335 s). Teks #42-#44 (335-344 s) cocok dengan audio.
- Yatbukh #39-#41 (323-333 s), Azya #16 (162.9 s).

## Perlu diperiksa manual (selisih kecil / ASR meragukan)
- Wada #103-104, #114-115, #181; Mushkilat #39, #44, #70, #76;
  Yatbukh #2, #27, #63-64; Shafiq #1, #59, #72, #77; Azya #17, #43, #71, #89, #97; Patrick #13, #106, #122.

## Temuan teknis
- Wada: waktu per kata rusak di ~179 dari 196 kalimat (semua kata menumpuk di ujung kalimat, jeda 0,05 detik).
- Shokolata #204: teks kalimat memuat "سَأَصِلُ أَوَّلًا", daftar kata tidak.
- Enam video punya `chunks: 0` di data dan file chunk di host aplikasi berisi episode lain dibanding transkripnya.
