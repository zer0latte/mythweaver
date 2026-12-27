# LAPORAN T-116 dadu d20 di combat | DEV-1
File: scripts/main/main.gd (menimpa file lama; sudah termasuk T-107b). Commit T-107b DULU pakai main.gd T-107b.
Dadu tampil untuk: serangan senjata, serangan spell, opportunity attack pemain, save concentration.
Tidak tampil: initiative, lemparan musuh/NPC, save musuh terhadap spell, damage.
Damage, log, dan giliran diproses sesudah dadu selesai. Save concentration: HP berkurang dulu, baru dadu.
Tombol Back HP diabaikan selama dadu tampil.
Mode headless (tes) melewati dadu; static var dice_in_headless = true untuk menampilkannya (DEV-4 bila mau dites).
Tes (Godot 4.8 Linux): run_tests Gagal 0, run_stat_tests Gagal 0.
Tes sementara dadu (headless, dipaksa tampil): 4 jenis lemparan menunggu dadu; tap 2x menutup, karakter tidak bergerak. User: belum tes.

## Tes manual (di HP)
1. ACTION > ATTACK: dadu muncul, angkanya sama dengan "d20 (..)" di log. Advantage/disadvantage: angka yang terpakai.
2. Tap saat dadu berguling: langsung mendarat. Tap lagi: tutup. Karakter tidak ikut bergerak.
3. Cleric: pakai Bless, biarkan kena pukul: dadu muncul (save concentration).
4. Musuh lewat keluar dari jangkauan: dadu muncul untuk opportunity attack. (Goblin biasanya Disengage.)
5. Wizard: Fire Bolt memunculkan dadu.

## Commit (sesudah T-107b)
git pull
git add scripts/main/main.gd docs/laporan/LAPORAN_T-116_DEV-1.md
git commit -m "T-116: dadu d20 tampil di combat"
git push
