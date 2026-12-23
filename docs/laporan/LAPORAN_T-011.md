# LAPORAN T-011: tombol Back Android di layar menu

**ID:** T-011 | **Akun:** DEV-2 | **Tanggal:** 23 Des 2026 | **Commit basis:** 78ae6f2
**File diubah:** `scripts/main/main_menu.gd`, `character_select.gd`, `prologue.gd`
**Commit:** belum; pesan usulan: `[DEV-2][T-011] Back Android di layar menu`
**Hasil tes user:** belum

## Perilaku
| Layar | Back |
|---|---|
| Prolog | ke pilih karakter |
| Pilih karakter | ke menu utama |
| Menu utama | keluar game (tidak ada layar sebelumnya) |
| Combat | tidak diubah (T-007) |

## Tes AI
Godot 4.8 headless, notifikasi Back disimulasikan: navigasi lolos, Back di menu utama menutup game. Tes regresi: 23 tes, 95 pemeriksaan, Gagal: 0. Belum diuji di HP.

## Checklist tes user (export APK baru)
- [ ] Menu utama > START > Back: kembali ke menu utama
- [ ] START > CONFIRM > Back: kembali ke pilih karakter. Back lagi: menu utama
- [ ] Back di menu utama: game tertutup
- [ ] Masuk combat: Back tetap seperti T-007
- [ ] Combat > MAIN MENU > START > Back: kembali ke menu utama
- [ ] Tombol BACK dan CONTINUE di layar tetap normal

## Keputusan baru
Tidak ada. Asumsi: Back di menu utama = keluar, tanpa dialog konfirmasi.

## Sisa / risiko
- Kembali dari prolog, pilihan kelas/ras reset ke Fighter/Human (perilaku `character_select` saat dibuka). Kalau mau diingat, buat tiket kecil.
- Repo masih bisa di-clone tanpa login (public), padahal handoff menyebut private.
