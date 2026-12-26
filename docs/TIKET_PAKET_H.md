# TIKET PAKET H (27 Des 2026)

## T-097 | DEV-2 | chip NPC pembantu
File: scripts/main/combat_hud.gd (update_turn_chips). side "player" biru, "ally" hijau, "enemy" merah.
Selesai: [ ] chip Maren/prajurit hijau.

## T-099 | DEV-2 | daftarkan 12 potret + fallback
File: scripts/main/character_select.gd. Potret portrait_<id>_01.png; face_center perkiraan PM (cek di layar):
barbarian_half_orc_male 0.55,0.22 | bard_tiefling_male 0.53,0.20 | cleric_dragonborn_female 0.54,0.19
cleric_dragonborn_male 0.53,0.20 | cleric_half_orc_female 0.52,0.19 | cleric_half_orc_male 0.54,0.18
cleric_tiefling_male 0.52,0.18 | druid_half_orc_female 0.51,0.20 | fighter_half_orc_female 0.52,0.19
fighter_half_orc_male 0.58,0.19 | rogue_half_orc_male 0.53,0.21 | sorcerer_half_orc_female 0.51,0.20
Fallback: bila class + ras + gender tidak punya potret, tawarkan potret ras + gender sama dari class lain.
Selesai: [ ] token di wajah [ ] fallback tampil [ ] tes tidak bertambah gagal.

## T-098 | DEV-4 | test_56
File: tests/run_tests.gd. E1/E2/E3 sekarang berisi 1/3/2 musuh (T-095, disengaja). Selesai: Gagal 0.

## T-096 | DEV-1 | token pemain dari potret
File: scripts/main/main.gd. Bergantung T-099. Potong kepala + bahu potret terpilih (path + face_center dari
PORTRAITS di character_select.gd, hanya dibaca), cara sama seperti token Maren. Tanpa potret: token lama.
Selesai: [ ] token sesuai pilihan untuk 3 karakter [ ] wajah tidak terpotong [ ] tes Gagal 0.
