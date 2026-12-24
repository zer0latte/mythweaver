# LAPORAN T-017: P1 (performa Archer) + U1 (Goblin dari database)

**ID:** T-017 | **Akun:** DEV-1 | **Tanggal:** 24 Des 2026 | **Commit basis:** 34f6afe
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
- **P1:** pencarian tile tembak sekarang satu kali BFS. `find_path` dipecah menjadi `build_came_from` dan `trace_path`, dipakai bersama sehingga aturan jalurnya tetap satu.
- **U1:** Goblin dan Archer dibuat dengan `create_enemy()` dari `enemy_database.gd` (`duplicate(true)`). Posisi awal tetap di `main.gd` (Goblin (11,4), Archer (15,4)).

## Tes AI (Godot 4.8 headless, Linux)
- `tests/` tidak diubah: 29 tes, 117 pemeriksaan, **Gagal: 0**.
- Dibandingkan dengan versi 34f6afe: data awal musuh, jalur tembak dan `find_path` pada 3000 posisi acak, serta 6 pertarungan ber-seed (isi HUD tiap giliran) identik.
- Waktu `find_firing_path` di mesin tes: rata-rata 48,8 ms menjadi 2,9 ms; terburuk 160 ms menjadi 6,4 ms. Angka di HP belum diukur.

## Checklist tes user
**PC**
- [ ] Tes otomatis: `Gagal: 0`
- [ ] F5: Goblin dan Archer di posisi dan HP seperti biasa (12 dan 13), tanpa error merah
- [ ] Archer mendekat, berhenti saat bisa melihat, dan menembak
- [ ] VICTORY, RESTART: dua musuh kembali HP penuh

**HP (APK baru)**
- [ ] Giliran Archer lancar, tidak tersendat
- [ ] Sekalian jalankan checklist HP di `LAPORAN_T-005.md`

## Keputusan baru
Tidak ada.

## Sisa / risiko
- Kelancaran di HP perlu dikonfirmasi.
- DEV-3: komentar di `enemy_database.gd` ("BELUM disambungkan ke combat", "Angka sama dengan ... main.gd") sudah usang. Database sekarang satu-satunya sumber angka musuh, jadi mengubahnya langsung mengubah game.
