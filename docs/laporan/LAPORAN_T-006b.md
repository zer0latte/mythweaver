# LAPORAN T-006b: suara heal, ekspor tanpa tests/ dan docs/, APK Playtest 0

**ID:** T-006b | **Akun:** DEV-5 | **Tanggal:** 24 Des 2026 | **Commit basis:** 61fdfb6
**File diubah:** `scripts/main/sfx.gd`, `export_presets.cfg` | **Commit:** belum | **Hasil tes user:** belum
**Pesan commit usulan:** `[DEV-5][T-006b] suara heal dan filter ekspor`

## Perubahan
- `sfx.gd`: suara baru `"heal"` (`make_heal()`, empat nada naik, 0,75 detik).
- `export_presets.cfg`: `exclude_filter="tests/*, docs/*"`.

## Butuh dari DEV-1 (belum dikerjakan)
Di `scripts/main/main.gd`, fungsi `use_second_wind()`, tepat setelah baris `GameManager.heal_player(dice_roll + level)`, tambahkan (indentasi 1 TAB):

	sfx.play("heal")

Tanpa baris ini suara heal tidak berbunyi.

## Tes AI (Godot 4.8 headless, Linux)
- Tes regresi: 36 tes, 151 pemeriksaan, Gagal: 0.
- `make("heal")` menghasilkan audio. Suaranya belum didengarkan.
- Export pack dengan preset Android: tidak ada file `docs/` atau `tests/`; `sfx` dan `credits` ikut.
- APK tidak dibuild; belum diuji di HP.

## Checklist tes user
- [ ] Second Wind saat terluka: suara heal terdengar (setelah baris DEV-1 masuk)
- [ ] APK terpasang di HP, suara keluar
- [ ] CREDITS tampil di HP
- [ ] `git status`: APK dan keystore tidak ikut

## Keputusan baru
Tidak ada.

## Sisa / risiko
- APK Playtest 0 belum dibuat.
- `package/unique_name` masih `com.example.$genname`, `version/name` kosong.
- Preset hanya arm64-v8a: HP 32-bit tidak bisa memasang.
- `.gitignore` belum memuat `*.keystore`; repo PUBLIC menurut handoff.
