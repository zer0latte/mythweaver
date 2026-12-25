# LAPORAN T-074: skill check SRD + data adventure

**ID:** T-074 | **Akun:** DEV-3 | **Tanggal:** 25 Des 2026 | **Commit basis:** 02509e9
**File diubah:** `scripts/systems/game_manager.gd` | **File baru:** `scripts/data/adventure_database.gd`
**Commit:** belum | **Hasil tes user:** belum

## Skill check (GameManager)
- `skill_check(skill, dc, mode, dice)` -> `{skill, ability, rolls, chosen, bonus, total, dc, success}`.
- `get_skill_bonus(skill)`: mod ability + proficiency; expertise dua kali.
- 18 skill. Natural 20/1 tidak otomatis. Halfling Lucky (ulang natural 1). Stealth disadvantage untuk scale/chain mail.
- Belum dimodelkan: Jack of All Trades (fitur level 2, ditunda), bonus dari spell (Bless tidak berlaku pada ability check).

## Data adventure
`ADVENTURES` (kartu S0b), `START_SCENE`, `DEFEAT_LINE`, `SCENES` (S2 sampai S6), `LINES` (16 ID naskah T-065, teks Inggris).

## Untuk DEV-1 (T-072) dan DEV-2 (T-073)
- Ikuti `next` sampai `""`. Tipe: narration, combat, skill_check, rest, ending.
- `lines` pada combat (E3: BOSS_00, BOSS_01) tampil sebelum combat. Kalah: tampilkan `DEFEAT_LINE`.
- S4: tampilkan `lines`, panggil `skill_check`, lalu `success` / `failure`; `player_first` dipakai di E2.
- `player_first: false` berarti initiative dilempar biasa, bukan musuh duluan.
- Posisi musuh dan long rest/level up tidak ada di sini (T-072).

## Tes AI (Godot 4.8 headless)
- `run_tests.gd`: 55 tes, 900 pemeriksaan, Gagal: 0. `run_stat_tests.gd`: 12 tes, Gagal: 0.
- Skrip sementara: alur S2-S6 tersambung, semua ID naskah dan musuh ada, bonus proficiency/expertise benar. Tes tetap belum ada (DEV-4).

## Checklist tes user
- [ ] `run_tests.gd`: Gagal: 0
- [ ] F5: game berjalan seperti biasa (belum ada tampilan baru).
- [ ] Commit beserta `.uid`, saran pesan: `[DEV-3][T-074] skill check SRD dan data adventure`

## Catatan untuk PM
- Ada dua versi alur tutorial: `docs/ALUR_ADVENTURE_TUTORIAL.md` (terpoles, disetujui; dipakai di sini) dan `docs/spesifikasi/ALUR_ADVENTURE_TUTORIAL.md` (draf lama). Sebaiknya yang lama dihapus atau diganti.
- "Data adventure" yang tertunda dari T-069 sudah tercakup di tiket ini.
