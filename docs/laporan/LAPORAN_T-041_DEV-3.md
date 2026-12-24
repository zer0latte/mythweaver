# LAPORAN T-041: data karakter, dragon ancestry, STR 13

**ID:** T-041 | **Akun:** DEV-3 | **Tanggal:** 24 Des 2026 | **Commit basis:** e629a3c
**File diubah:** `scripts/data/class_database.gd`, `scripts/data/race_database.gd`, `scripts/systems/game_manager.gd`, `scripts/systems/stat_builder.gd`
**Commit:** belum | **Hasil tes user:** belum

## Isi
- **Data karakter:** `GameManager.set_character(data, builder)` memvalidasi lalu menyimpan. Hasil `""` = sukses, selain itu pesan error. `player_data` kini memuat name, gender, portrait_id, abilities, skills, expertise, race_choices, damage_resistances.
- **Dragon ancestry:** `DRAGON_ANCESTRY_DATABASE` (10 jenis: damage type, bentuk dan panjang breath, save).
- **STR 13 Chain Mail:** `str_min: 13`. STR di bawahnya mengurangi movement 2 tile; Dwarf kebal. Armor tetap bisa dipakai.

## Kontrak untuk T-033 (DEV-2)
- Panggil `set_character` saat BEGIN ADVENTURE, sebelum `start_new_adventure()`.
- Key `data`: `class, race, name, gender, portrait_id, method` ("standard" / "point_buy" / "random"), `base_scores` (sebelum bonus race), `class_skills, expertise, race_choices {abilities, skills, dragon_ancestry}`.
- Method "random" wajib mengirim instance StatBuilder yang melempar dadu.
- Tersedia: `check_name()`, `get_dragon_ancestries()`.
- `select_class` / `select_race` dengan nilai berbeda menghapus karakter tersimpan.

## Batasan
- Penyimpanan hanya selama game berjalan, **bukan save ke disk**.
- `portrait_id` belum divalidasi (potret belum ada). Breath Weapon belum dipakai combat.

## Tes AI (Godot 4.8 headless)
- `tests/run_tests.gd`: 44 tes, 308 pemeriksaan, Gagal: 0.
- Skrip sementara: simpan Dragonborn, Dwarf, Half-Elf Rogue; expertise dobel dan nama "..." ditolak; penalti movement sesuai. Tes tetap untuk `set_character` belum ada (DEV-4, T-044).

## Checklist tes user
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5: pilih karakter dan combat berjalan seperti biasa.
- [ ] Commit, saran pesan: `[DEV-3][T-041] data karakter, dragon ancestry, STR 13`

## Catatan untuk PM
`stat_builder.gd` ada di `scripts/systems/`, di luar wilayah DEV-3 yang tertulis di 0B (dibuat DEV-5 di T-024). Diubah 8 baris untuk penalti STR.
