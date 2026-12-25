# PROMPT PAKET G (handoff v67)

## 1. DEV-3 (sesudah patch lama di-push)
```
cast resume, saya akun DEV-3, tiket T-093 (scene menyalakan lentera). git pull dulu.
Kalau patch T-091 belum ada di git log, berhenti dan lapor.
File: scripts/data/adventure_database.gd.
- Sisipkan 1 scene narasi baru antara E3 dan S6. S5 sudah dipakai api unggun: pakai id baru (usul S5B), jangan ubah id lama.
- LIGHT_01 (narator): "You set the flame-stone in its cradle and touch your torch to it. The flame catches."
- Ubah END_01 jadi: "Light pours from the tower and spills across the valley."
- Kalau tes atau file lain perlu diubah, jangan diedit; tulis di LAPORAN.
Kriteria: E3 -> S5B -> S6, Gagal 0. Commit "[DEV-3][T-093] ...", lalu LAPORAN.
```

## 2. DEV-1 (23.30)
```
cast resume, saya akun DEV-1, tiket T-092 (NPC pembantu di combat).
Jalankan git status sebelum git pull. Kalau ada perubahan main.gd belum di-commit, jangan ditimpa; lapor dulu.
File: scripts/main/main.gd. Data dari ally_database.gd dan "allies" di adventure_database.gd.
- NPC muncul dekat pemain, ikut initiative, bergerak dan menyerang otomatis.
- Musuh menargetkan lawan terdekat (pemain atau NPC); opportunity attack tetap berlaku.
- NPC HP 0 keluar dari combat, bukan kalah. Pemain HP 0 tetap kalah.
- Menang bila semua musuh mati atau kabur. Retry memunculkan NPC lagi dengan HP penuh.
- Token Maren dipotong dari portrait_npc_warden_maren_01.png; prajurit dari
  assets/art/characters/npcs/token_human_keep_soldier_01.png (kalau belum ada, lingkaran + huruf).
- Ring NPC beda warna dari pemain dan musuh.
- Cek apakah spawn musuh siap untuk goblin_archer tambahan di E3 (T-095); tulis di LAPORAN.
Kirim checklist tes, commit "[DEV-1][T-092] ...", lalu LAPORAN.
```

## 3. DEV-2 (23.40, sesudah T-093 di-push)
```
cast resume, saya akun DEV-2, tiket T-094 (ilustrasi Ashford). git pull dulu.
Jangan sentuh main.gd (T-092 di DEV-1). Kalau punya perubahan main.gd belum di-push, lapor dulu.
File: prologue.gd. Id scene ikut LAPORAN T-093:
S4 = illustration_ashford_03_courtyard, S5 = _04_campfire, scene lentera = _05_lantern_lit, S6 = _06_ending.
Hapus pemetaan nama lama (04_ending, 05_camp) kalau ada.
Kriteria: tiap scene menampilkan gambar yang benar. Commit "[DEV-2][T-094] ...", LAPORAN.
Sesudah lolos, lanjut T-052.
```

## 4. DES-1 (sekarang): emblem
```
cast resume, saya akun DES-1, tiket T-080 (emblem class). git pull dulu.
Folder: assets/art/ui/emblems/. Buat SVG sumber + PNG 256x256 transparan, nama emblem_<class>.png.
Gaya: crest bulat besi + emas, garis tinta tebal, cel shading, satu simbol di tengah, terbaca di 48 px, tanpa teks.
Batch contoh dulu: fighter (pedang + perisai), wizard (buku terbuka + bintang), rogue (dua belati silang).
Tunggu persetujuan saya sebelum 9 sisanya: cleric, ranger, barbarian, bard, druid, monk, paladin, sorcerer, warlock.
Catat entri untuk asset ledger di LAPORAN.
```

## 5. ALT-1 (sekarang)
Lampirkan illustration_ashford_01_prologue.png. Nama: illustration_ashford_04_campfire.png (timpa).
```
Match the attached image's art style and world: bold ink outlines, cel shading, saturated dark medieval fantasy.
Landscape 16:9. A small campfire in a sheltered corner of the ruined keep at night, one bedroll and a travel pack
beside it, a green banner with a gold tree, the unlit dark lantern tower far behind.
No people, no characters, no silhouettes. No text, no watermark, no UI. Original design.
```
Lampirkan token_goblin_scout_01.png. Nama: token_goblin_archer_01.png (folder assets/art/enemies/).
```
Same art style as attached. Square 1:1 head-and-shoulders bust of a goblin archer with a short bow and a quiver,
leather hood, clearly different from the attached goblin, very dark plain background, no text. Original character.
```

## 6. DEV-3 (sesudah T-092 lolos)
```
cast resume, saya akun DEV-3, tiket T-095 (balance). git pull dulu.
File: adventure_database.gd. Hanya E3: tambah 1 goblin_archer. E2 jangan diubah dulu.
Kalau posisi spawn diatur di main.gd, jangan diedit; lapor.
Tes: boss dengan Fighter dan 1 class spell, NPC aktif. Catat menang/kalah dan sisa HP. Sekalian catat hasil E2.
Commit "[DEV-3][T-095] ...", LAPORAN.
```

## 7. DEV-1 (sesudah T-092)
```
cast resume, saya akun DEV-1, tiket T-096 (token pemain). git pull dulu.
File: main.gd. Token pemain di combat dipotong (kepala + bahu) dari potret race + gender yang dipilih,
caranya sama seperti token Maren. Kalau potret tidak ada, pakai token lama.
Tes: semua race dan gender, wajah tidak terpotong. Commit "[DEV-1][T-096] ...", LAPORAN.
```
