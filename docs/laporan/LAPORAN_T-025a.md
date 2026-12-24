# LAPORAN T-025a: dadu, stat_builder, d20 vs AC, damage dice

**ID:** T-025a | **Akun:** DEV-1 | **Tanggal:** 24 Des 2026 | **Commit basis:** 74a507e
**Commit:** belum | **Hasil tes user:** belum

## File
| File | Perubahan | Wilayah |
|---|---|---|
| `scripts/systems/dice.gd` | baru | DEV-1 |
| `scripts/main/main.gd` | serangan pakai dice, teks HUD | DEV-1 |
| `scripts/systems/game_manager.gd` | stat dari `stat_builder`; angka prototipe dibuang | DEV-3 |
| `scripts/data/enemy_database.gd` | Goblin Scout dan Archer HP 7, AC 15; komentar usang | DEV-3 |

Dua file DEV-3 diubah karena tiket ini tidak bisa selesai tanpanya.

## Aturan yang berlaku (mengikuti SRD)
- d20 + attack bonus vs AC; natural 20 kena dan critical (dadu damage 2x); natural 1 meleset.
- Damage = dadu + modifier, minimal 0. `defense` tidak dipakai lagi.
- Halfling/Gnome dengan Greataxe atau Longbow: disadvantage.
- Goblin HP 7, AC 15; serangan musuh +4, 1d6+2.
- Jangkauan mengikuti senjata: Bard, Cleric, Druid, Rogue jadi 1.
- Bonus lama Human/Elf diganti bonus ability.
- Suara serangan jarak 1 memakai suara melee.

## Tes AI (Godot 4.8 headless, Linux)
- Tes sementara dice dan combat: lolos.
- `tests/run_stat_tests.gd`: 12 tes, 5.704 pemeriksaan, Gagal: 0.
- `tests/run_tests.gd` **apa adanya: banyak gagal (angka dan teks lama)**.
- Salinan sementara `run_tests.gd` yang angkanya disesuaikan: 36 tes, 151 pemeriksaan, Gagal: 1 ("Elf tetap +1 attack"; Elf Fighter sekarang +4, Human +5, sesuai SRD). Salinan ini tidak disimpan.
- Bot sederhana, 40 combat per kelas (Human), menang: Fighter 12, Ranger 14, Wizard 1. Bot tidak memakai Second Wind atau berlindung, jadi ini hanya indikasi.
- Screenshot desktop: kartu dan ticker terbaca. Belum diuji di HP.

## Checklist tes user
Tes otomatis `run_tests.gd` **akan gagal** sampai DEV-4 memperbaruinya.
- [ ] `run_stat_tests.gd`: `Gagal: 0`
- [ ] F5 Fighter: kartu menunjukkan HP 12, ATK +5, DMG 1d8+3, AC 18
- [ ] Kartu Goblin: HP 7, AC 15, DMG 1d6+2
- [ ] Ticker menampilkan "d20 (..) +5 = .. vs AC .. - HIT/MISS"
- [ ] Damage berubah-ubah antar serangan
- [ ] Second Wind, VICTORY, DEFEAT, RESTART normal
- [ ] Pilih Bard: menyerang dari jarak 1 dengan suara melee
- [ ] Halfling Ranger: ticker menampilkan dua angka d20
- [ ] HP: pesan dua musuh di ticker terbaca

## Untuk departemen lain
- **DEV-4:** perbarui tes 01, 02, 11, 12, 14, 15, 17, 18, 23, 25, 32, 36. Pakai `m.dice.set_seed()`. Kunci musuh sekarang `attack_bonus` (int) dan `damage` (string), bukan `attack`. Tambah tes dadu.
- **DEV-2:** `character_select.gd` masih menampilkan "DEFENSE: 0", "ATTACK" (isinya attack bonus), dan teks "Prototype combat bonus: +2 HP / +1 Attack" yang sudah salah. Catatan "Prototype stats" juga perlu ditinjau.
- **DEV-3:** review perubahan di `game_manager.gd` dan `enemy_database.gd`; kunci `attack`/`defense` musuh bisa dihapus.

## Sisa / risiko
- Keseimbangan: combat 1 lawan 2 di level 1 sekarang berat, terutama Wizard/Sorcerer (HP 8). Perlu keputusan sebelum Playtest berikutnya.
- Belum: Chain Mail syarat STR 13 (tidak berefek selama skor standar), disadvantage jarak jauh saat musuh menempel, animasi dadu, initiative (T-025b), Fighting Style, Rage, Sneak Attack, Martial Arts.
