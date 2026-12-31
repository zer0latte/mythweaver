# LAPORAN T-129 - DEV-1 (animasi combat)

- Tanggal: 31 Des 2026
- Basis: commit 703b5ec (sudah termasuk T-128 dan T-130). Godot 4.8 stable Linux.
- File diubah: scripts/main/main.gd
- Hasil tes (headless): run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-1][T-129] animasi combat"

## Yang ditambah
- Serangan melee: token maju lalu kembali (pemain, musuh, NPC, opportunity attack, Unarmed Strike).
- Ranged: panah. Spell serang/save: bola warna sesuai spell; Magic Missile beberapa bola.
- Kena damage: kilat merah. Angka damage / MISS muncul saat serangan sampai.
- Heal (spell, Second Wind, potion): kilat hijau.
- Critical: peta bergetar (HUD diam).
- Tumbang: token memudar (musuh, NPC, pemain).

## Aturan dan tes
- Animasi hanya tampilan, tidak pernah di-await: aturan, urutan giliran, dan jeda giliran tidak berubah.
- Cek visual: render di Linux untuk maju, proyektil, kilat merah/hijau, memudar, dan posisi peta kembali sesudah getar.

## Checklist tes director (PC dan HP)
1. Fighter: serang dari sebelah (maju). Ranger/Wizard: serang dari jauh (proyektil).
2. Second Wind atau potion: kilat hijau.
3. Kalahkan musuh: token memudar. Kalah: token pemain memudar.
4. Critical: layar bergetar (jarang, sekitar 1 dari 20 serangan).
5. Rasakan kecepatannya: kalau terlalu cepat/lambat, angkanya ada di bagian ANIMASI (T-129) di atas main.gd.

## Sisa kerja & risiko
- Suara, teks pesan, dan HP bar berubah saat serangan dimulai, sedikit lebih dulu dari efek kena (maks. sekitar 0,5 detik).
- Heal tidak punya proyektil; Bless dan Hunter's Mark belum ada animasi.
- Belum dicek di HP.
