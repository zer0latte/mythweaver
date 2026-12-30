# LAPORAN T-124 - DEV-1 (potion + Sneak Attack, Rage, Martial Arts)

- Tanggal: 30 Des 2026
- Basis: commit 1b1bb94 (sudah termasuk T-125). Godot 4.8 stable Linux, headless.
- File diubah: scripts/main/main.gd, scripts/main/combat_hud.gd (tinggi tombol submenu saja)
- Hasil tes: run_tests 72 tes / 1772 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0. Cek tambahan fitur baru (di luar repo): 52, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-1][T-124] potion di combat, Sneak Attack, Rage, Martial Arts"

## Yang ditambah
- POTION xN di menu ACTION (muncul kalau punya potion). Pakai 1 Action, pulih 2d4+2. Mati kalau HP penuh.
- Rogue: Sneak Attack +1d6 (critical 2d6) kalau advantage, atau ada kawan di sebelah target tanpa disadvantage. Otomatis.
- Barbarian: RAGE di menu BONUS ACTION, 2x per long rest. +2 damage melee, damage senjata musuh jadi setengah, maksimal 10 ronde.
- Monk: UNARMED STRIKE di menu BONUS ACTION sesudah ATTACK, kalau ada musuh di sebelah. 1d4 + mod. Quarterstaff dihitung senjata monk (SRD).

## run_balance.gd (% menang, 100 combat per kotak; sebelum → sesudah)
Sebelum/sesudah dijalankan di basis 1716e21 (T-125 tidak mengubah combat). Bot bawaan tidak menekan Rage / Unarmed Strike, jadi angka "bot fitur" dari salinan bot sementara yang menekannya.

| Class | E2 Perception berhasil | E2 Perception gagal | E3 |
|---|---|---|---|
| Barbarian | 46 → 29 (bot fitur: 72) | 14 → 21 (bot fitur: 67) | 30 → 27 (bot fitur: 65) |
| Bard | 39 → 44 | 15 → 32 | 45 → 54 |
| Cleric | 71 → 74 | 7 → 18 | 57 → 55 |
| Druid | 34 → 29 | 10 → 6 | 48 → 56 |
| Fighter | 57 → 54 | 37 → 48 | 52 → 56 |
| Monk | 15 → 18 (bot fitur: 24) | 18 → 12 (bot fitur: 26) | 13 → 19 (bot fitur: 21) |
| Paladin | 46 → 41 | 40 → 37 | 48 → 45 |
| Ranger | 69 → 73 | 22 → 13 | 66 → 71 |
| Rogue | 12 → 25 | 15 → 9 | 9 → 14 |
| Sorcerer | 76 → 73 | 7 → 12 | 84 → 94 |
| Warlock | 59 → 57 | 4 → 7 | 61 → 78 |
| Wizard | 78 → 76 | 14 → 11 | 88 → 85 |

Cara baca:
- Acak: class yang tidak disentuh pun bergeser sampai 17 poin. Selisih kecil jangan dianggap perubahan.
- Barbarian dengan Rage naik jauh (65-72%). Di E2 bot mulai dengan 2 Rage penuh; di game bisa sudah terpakai di E1.
- Monk dan Rogue masih lemah. E2 Perception gagal masih berat untuk hampir semua class.
- Potion tidak ikut disimulasikan.

## Checklist tes director
1. Persuasion berhasil (dapat potion), masuk combat, HP berkurang, ACTION > POTION: HP naik, stok turun.
2. Barbarian: BONUS ACTION > RAGE, serang (+2), kena serangan (damage setengah). Satu giliran tanpa menyerang/kena: Rage habis.
3. Monk: ATTACK, lalu BONUS ACTION > UNARMED STRIKE.
4. Rogue: serang musuh yang bersebelahan dengan Keep Soldier: muncul "Sneak Attack +N".
5. Caster yang punya potion: 5 tombol ACTION muat di layar HP.

## Sisa kerja & risiko
- DEV-3: jumlah Rage terpakai belum masuk file save. Tutup game lalu Continue = Rage penuh lagi. Perlu simpan rage_spent_entering dan rage_entering_id (seperti wind_spent_entering).
- DEV-4: run_balance.gd perlu diajari Rage, Unarmed Strike, dan potion; belum ada tes permanen untuk fitur T-124.
- Belum dibuat: advantage STR check/save saat Rage, mengakhiri Rage sendiri, Ki (Monk level 2).
- Tampilan baru dicek lewat ukuran node, belum dilihat mata di HP.
