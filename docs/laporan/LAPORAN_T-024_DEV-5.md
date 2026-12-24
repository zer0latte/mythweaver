# LAPORAN T-024: stat_builder dan ability score

**ID:** T-024 | **Akun:** DEV-5 (cadangan DEV-3) | **Tanggal:** 24 Des 2026 | **Commit basis:** 65273e6
**File baru:** `scripts/systems/stat_builder.gd` | **File lama diubah:** tidak ada
**Commit:** belum; pesan usulan: `[DEV-5][T-024] stat_builder dan ability score`
**Hasil tes user:** belum

## Isi
- Standard array (per class), point buy (27 poin, skor 8-15), random 4d6 buang terendah dengan maksimal 3 lempar ulang.
- Bonus race (termasuk 2 pilihan Half-Elf), maks 20.
- HP, AC, attack bonus, damage, jangkauan, movement, proficiency, spell attack/save DC.
- `set_seed()` untuk tes. Belum disambungkan ke GameManager atau combat.

## Cara pakai
- `StatBuilder.build(class_id, race_id, level, base_scores, race_choices)`; hasil `{}` = input tidak sah.
- `build()` tidak memeriksa metode skor. Layar UI wajib memanggil `check_scores(method, scores)` dulu.
- Metode random: satu instance `StatBuilder.new()` per karakter baru, lalu `roll_scores()`.

## Tes AI (Godot 4.8 headless, Linux)
- Tes sementara: 456 pemeriksaan, Gagal: 0 (12 class x 9 race x level 1-4, contoh angka, point buy, seed, batas lempar ulang). Tidak disimpan di repo.
- Regresi `tests/run_tests.gd`: 36 tes, 151 pemeriksaan, Gagal: 0.

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5: permainan berjalan seperti sebelumnya, tanpa error merah

## Pilihan DEV-5 (perlu persetujuan)
- Level dibatasi 1-4; di atas itu butuh ASI, Extra Attack, dan skala cantrip.
- Half-Elf tanpa pilihan tetap terhitung (hanya CHA+2), ditandai `pending_ability_choices = 2`.
- Monk level 2+ mendapat +2 tile (Unarmored Movement, angka dari SRD, bukan dari database).

## Sisa / risiko
- DEV-4 (T-031): tes permanen di `tests/`.
- Saat disambungkan (T-025), angka turun jauh: Fighter Human level 1 HP 12 (handoff/rencana: sekarang 24). Movement Rogue dan Monk level 1 jadi mengikuti race, bukan 7.
- Belum dihitung: Fighting Style, Rage, Sneak Attack, Martial Arts die, skill, saving throw.
