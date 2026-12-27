# LAPORAN T-108 (DEV-2)
Basis: 48e1524. Commit: belum (director). Usulan pesan: `[DEV-2][T-108] dadu d20 3D + play_d20 di HUD`

## File (folder scripts/main/)
- `dice_d20.gd` (baru): d20 3D dibuat lewat kode (tanpa aset), ringan untuk Compatibility.
- `combat_hud.gd`: `play_d20(final_value)` dan signal `dice_finished`.
- `main.gd` tidak diubah, jadi dadu BELUM muncul di game sampai T-116.

## Untuk DEV-1 (T-116)
    hud.play_d20(angka_d20)
    await hud.dice_finished
- Kirim angka dadu 1-20 tanpa bonus (advantage/disadvantage: angka yang terpakai).
- Panggil hanya untuk lemparan pemain.
- Selama dadu tampil, input ditahan, tapi logika main.gd tetap jalan: hasil (damage, log, giliran) harus sesudah await.

## Perilaku
Berguling 1,2 detik, diam 0,9 detik, tutup sendiri. Tap 1 = langsung mendarat, tap 2 = tutup. Enter/Space sama.

## Uji (Godot 4.8, Linux; belum di HP)
- Skrip uji sementara: gagal 0 (angka 1-20 mendarat tegak, sisi berhadapan = 21, signal sekali, tap tidak tembus ke HUD).
- Screenshot di layar combat E1 (1280x720).
- tests/run_tests.gd: test_30, 56, 57, 59 gagal, dengan dan tanpa perubahan ini. HANDOFF v73 hanya menyebut test_57; perlu dicek PM/DEV-4.

## Cek director (setelah T-116)
[ ] mulus di HP  [ ] angka terbaca  [ ] skip tidak menggerakkan karakter
