# LAPORAN T-092: NPC pembantu di combat

**ID:** T-092 | **Akun:** DEV-1 | **Tanggal:** 26 Des 2026 | **Commit basis:** 8991b0f (rebase)
**File diubah:** `scripts/main/main.gd`, laporan ini
**Hasil tes user:** belum
**Commit:** "[DEV-1][T-092] NPC pembantu di combat" (branch `dev1/t-092-t-095`, belum masuk main)

## Isi
- NPC dibuat dari `allies` (E2 Keep Soldier, E3 Warden Maren), ikut initiative, bergerak dan menyerang otomatis.
- Musuh menargetkan lawan terdekat (jarak tile). Sama dekat: yang sudah bisa diserang, lalu pemain.
- Opportunity attack berlaku dua arah antara NPC dan musuh. Goblin memakai Nimble Escape juga terhadap NPC.
- NPC HP 0 hilang dari peta dan urutan giliran, bukan kalah. Retry memulihkan.
- Tile NPC tidak bisa dilewati. Unit non-pemain tidak menembus tile pemain.
- Pemanah musuh disadvantage bila ada lawan menempel (pemain atau NPC).
- Ring NPC hijau. Token Maren dipotong dari potretnya.

## Tes AI (Godot 4.8 headless, Linux)
- `run_tests.gd`: 65 tes, Gagal: 0. `run_stat_tests.gd`: 12 tes, Gagal: 0.
- Skrip sementara (tidak di-commit): spawn, retry, target terdekat, NPC tumbang, OA dua arah, 6 combat penuh.
- Screenshot E2 dan E3: token dan ring tampil.

## Sisa / risiko
- Chip giliran NPC berwarna merah seperti musuh (`combat_hud.gd`, wilayah DEV-2: warnai side "ally").
- NPC belum punya kartu status saat di-tap.
- Spell area dan Bless belum berlaku untuk NPC.
- Spawn goblin_archer tambahan (T-095): siap, lihat LAPORAN T-095.
- `tests/` belum punya tes NPC (DEV-4).
