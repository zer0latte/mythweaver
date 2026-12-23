# Checklist regresi combat (manual)

Jalankan dulu tes otomatis (README.md). Daftar ini untuk hal yang tidak bisa dinilai tes headless: tampilan, suara, dan sentuhan asli.

Tanggal: ____  Commit: ____  Perangkat: ____

## PC (F5)
- [ ] Menu -> pilih kelas/ras -> prolog -> combat berjalan tanpa error merah
- [ ] Highlight: tile putih (pemain), biru (bisa dicapai), merah (musuh bisa diserang)
- [ ] Token berjalan mulus, langkah berbunyi
- [ ] Serang kena dan meleset: angka/MISS melayang, kilatan saat kena, HP bar turun, SFX sesuai kelas (coba Fighter, Ranger, Wizard)
- [ ] Giliran musuh: kamera mengikuti Goblin, lalu kembali ke pemain
- [ ] Scroll zoom, geser peta, tombol CENTER
- [ ] HUD tidak saling menimpa, semua teks terbaca
- [ ] Victory dan Defeat: layar dan suara; RESTART dan MAIN MENU berfungsi

## HP (APK baru)
- [ ] Tap tile, token, dan tombol akurat
- [ ] Pinch zoom dan geser tidak memicu gerak atau serangan
- [ ] Tombol/gestur Back di combat: mundur satu langkah, game tidak tertutup
- [ ] Back saat giliran musuh dan di layar hasil: game tetap terbuka
- [ ] HUD tidak terpotong notch atau tepi layar; landscape benar
- [ ] Tidak patah-patah, terutama saat suara pertama kali diputar

## Catatan / temuan
-

## Belum dicakup (tambahkan setelah tiketnya selesai)
- T-005: batu menghalangi tembakan (air tidak), 2 musuh, targeting, urutan giliran
- T-004: Second Wind dan daftar aksi
- T-011: Back di layar menu
