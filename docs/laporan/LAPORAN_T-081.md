# LAPORAN T-081: submenu ACTION dari state["actions"]

**ID:** T-081 | **Akun:** DEV-2 | **Tanggal:** 25 Des 2026 | **Commit basis:** 02509e9
**File diubah:** `scripts/main/combat_hud.gd` | **Commit:** patch `[DEV-2][T-081]`, belum di-push
**Hasil tes user:** belum

## Perubahan
- Tombol ATTACK tetap diganti tombol dari data: ATTACK, DASH, DISENGAGE. Menekan mengirim `ability:<id>`.
- Aksi nonaktif berwarna abu-abu dengan alasannya.
- ACTION dan BONUS ACTION memakai satu fungsi pembuat tombol.
- Kartu MOVEMENT disembunyikan selama submenu ACTION terbuka (kalau tidak, menabrak tombol CENTER).

## Tes AI (Godot 4.8, Linux, 1280x720, ketukan tiruan)
- DASH: gerak jadi 12, ACTION mati.
- DISENGAGE: pesan tampil, ACTION mati.
- ATTACK: masuk konfirmasi serangan.
- `run_tests.gd`: 55 tes, Gagal: 0. `run_stat_tests.gd`: Gagal: 0.
- Belum diuji di HP.

## Checklist tes user
- [ ] ACTION berisi tiga tombol, tidak terpotong, mudah diketuk
- [ ] Musuh di luar jangkauan: ATTACK abu-abu "No target in range"
- [ ] DASH: "Moves left: 12/12", bisa jalan lebih dari 6 tile
- [ ] Menempel Goblin, DISENGAGE, menjauh: tidak ada opportunity attack
- [ ] ATTACK, CONFIRM: menyerang seperti biasa
- [ ] Giliran berikutnya ketiganya aktif lagi

## Keputusan baru
Tidak ada dari user.

## Sisa / risiko
- `main.gd` masih menerima `ability_attack` lama (dipakai tes); DEV-1 bisa menghapus nanti bersama tesnya.
- T-071 (DEV-4): tes OA, Dash, Disengage.
