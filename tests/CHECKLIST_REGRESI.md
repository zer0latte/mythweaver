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

## Dua musuh dan line of sight (T-005)
- [ ] Goblin dan Skeleton Archer tampil; Archer menembak dengan suara panah
- [ ] Musuh di balik batu tidak disorot merah, tap = "No line of sight!"
- [ ] Ranger bisa menembak menyeberangi air
- [ ] Bunuh satu musuh: kartu dan ring hilang, belum VICTORY
- [ ] HP: tidak ada jeda mengganggu di giliran Archer; pesan dua musuh terbaca utuh

## Second Wind (T-004)
- [ ] HP penuh: tombol abu-abu "HP is full"
- [ ] Terluka: ditekan, HP naik 2-11 (atau sampai penuh), angka hijau terlihat
- [ ] Sesudahnya masih bisa menyerang dan bergerak
- [ ] Dipakai sekali saja; RESTART membuatnya tersedia lagi
- [ ] Wizard: "No bonus actions available."
- [ ] HP: tombol mudah ditekan, teks dua baris tidak terpotong

## Aturan SRD dan dadu (T-025a)
- [ ] Fighter Human: HP 12, ATK +5, DMG 1d8+3, AC 18; Goblin: HP 7, AC 15
- [ ] Ticker: "d20 (..) +5 = .. vs AC .. - HIT/MISS/CRITICAL", terbaca di HP
- [ ] Halfling Ranger: "(disadvantage)" saat konfirmasi, dua angka d20 di ticker
- [ ] Second Wind berhenti di HP maksimal
- [ ] Bard/Cleric/Druid/Rogue: jarak 1, suara melee

## Chip turn order dan layar karakter (T-046, T-047)
- [ ] Urutan chip sama dengan ticker "Initiative: ..."; chip aktif mengikuti giliran
- [ ] Musuh mati hilang dari deretan
- [ ] Tap chip: kamera fokus; chip mudah diketuk dengan jempol
- [ ] Elf Rogue, Expertise Perception, ganti ke Human: BEGIN ADVENTURE tidak ditolak

## Alur adventure, OA, Dash, Disengage (T-071)
- [ ] New Game -> buat karakter -> S2, S3, E1, S4, E2, S5, E3, S6 -> main menu
- [ ] Ilustrasi dan potret Maren tampil; teks tidak terpotong di HP
- [ ] S4: tombol Perception DC 12, angka dadu terbaca; jika berhasil pemain jalan duluan di E2
- [ ] S5: level 2 dan HP penuh
- [ ] E3: naskah boss tampil; kalah -> naskah kalah, RETRY
- [ ] Keluar dari sebelah Goblin Scout/Skeleton = diserang (musuh jarak dekat); DISENGAGE mencegahnya
- [ ] DASH menambah gerak; setelah Dash tidak bisa menyerang
- [ ] Back di layar narasi: mundur satu baris, lalu konfirmasi keluar
