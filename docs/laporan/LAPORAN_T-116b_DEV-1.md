# LAPORAN T-116b dadu initiative | DEV-1 (permintaan director)
File: scripts/main/main.gd (menimpa file lama).
Isi: di awal combat dadu tampil untuk pemain, lalu tiap NPC (Bram E2, Maren E3). Musuh tanpa dadu.
Panel pesan menyebut pelempar dan total: "Initiative: Bram 2". Angka di dadu = d20 tanpa bonus.
E3 tanpa naskah di main.gd; bila combat punya naskah, dadu muncul sesudah CONTINUE.
Tes (Godot 4.8 Linux, sesudah T-077a): run_tests Gagal 0, stat Gagal 0. Dadu dipaksa tampil: E1 1 dadu, E2 dan E3 2 dadu. User: belum tes.

## Tes manual
1. E1: 1 dadu, lalu combat mulai.
2. E2 / E3: dadu lu, lalu dadu ally; pesan di atas menyebut namanya.
3. Tap 2x melewati satu dadu, karakter tidak bergerak.

## Commit
git pull
git add scripts/main/main.gd docs/laporan/LAPORAN_T-116b_DEV-1.md
git commit -m "T-116b: dadu initiative untuk pemain dan ally"
git push
