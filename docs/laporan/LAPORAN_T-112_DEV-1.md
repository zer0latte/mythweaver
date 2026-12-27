# LAPORAN T-112: HP saat RETRY

**ID:** T-112 | **Akun:** DEV-1 | **Tanggal:** 27 Des 2026 | **Commit basis:** c4fece6
**File diubah:** `scripts/main/main.gd`
**Hasil tes user:** belum

## Isi
- Saat scene combat adventure dimuat, `player_data` dan `inventory` disalin (static var).
- RETRY memulihkan salinan itu: HP, slot, inventory sama seperti saat masuk. Second Wind tetap lewat `wind_spent_entering`.
- Combat non-adventure: RESTART tetap HP penuh.

## Tes AI (Godot 4.8 headless, Linux)
- Skrip sementara: Fighter dan Wizard masuk E2 terluka + slot berkurang, mati, RETRY 2x -> HP, slot, player_data sama.
- `run_tests.gd`: Gagal 36, daftar kegagalan sama persis dengan sebelum perubahan (T-110). `run_stat_tests.gd`: Gagal 0.
- Alur E1 -> E2 dan HP penuh sesudah S5 belum dimainkan manual.
