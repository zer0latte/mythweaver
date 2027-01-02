# LAPORAN TK-006 - DEV-1 (Wild Shape 4 bentuk, tameng AC, target attack, berry, Hide)

- Tanggal: 2 Jan 2027
- Basis: commit 6fdfd24. Godot 4.8 stable Linux.
- File diubah: scripts/main/main.gd, scripts/main/combat_hud.gd (wilayah DEV-2), tests/run_balance.gd (wilayah DEV-4)
- Commit: belum (director). Laporan ini menggantikan laporan TK-006 sebelumnya.

## Hasil tes
- run_tests: 81 / 1821, Gagal 0.
- run_stat_tests: 12 / 5704, Gagal 0.
- Tes sementara (di luar repo): 46 pemeriksaan, Gagal 0.
- run_balance Druid E3, 100 combat: menang 64% (bot hanya memakai Wolf).
- Tampilan dicek dari screenshot di PC virtual 1280x720. Belum dicoba di HP.

## Wild Shape (ACTION > WILD SHAPE > pilih bentuk, 2x per combat)
| Bentuk | HP | AC | Gerak | Serangan |
|---|---|---|---|---|
| Wolf | 11 | 13 | 8 | Bite +4, 2d4+2; prone (DC 11); Pack Tactics |
| Boar | 11 | 11 | 8 | Tusk +3, 1d6+1; Charge +1d6 dan prone; Relentless |
| Panther | 13 | 12 | 10 | Bite +4, 1d6+2; Pounce: Claw 1d4+2, lalu Bite bila prone |
| Black Bear | 19 | 11 | 8 | Bite +3, 1d6+2 dan Claw +3, 2d4+2 |

- Charge / Pounce: gerak terakhir minimal 4 petak lurus, target tepat di depan.
- Token memakai gambar di assets/art/characters/forms. Bila file hilang: potret + nama bentuk.
- Bar amber berisi HP beast, HP druid tampil di kartu HUD.

## Serangan dan target
- Kamera pindah ke target saat ATTACK / CAST, dan ikut saat target diganti.
- Panel berisi nama, HP, bonus vs AC, damage, jarak, status, advantage/disadvantage.
- Tombol < > muncul bila sasaran lebih dari 1 (PC: panah atau A / D). Status gerak dan tombol CENTER disembunyikan sementara.

## Berry
- Pop up: -, +, MAX, EAT, CANCEL. Maksimum sesuai HP yang hilang dan jumlah berry. Memakai 1 bonus action.

## Lain-lain
- Tameng AC di semua token; garis hijau saat AC naik sementara.
- Token rogue memudar saat Hidden, normal lagi setelah menyerang atau kena damage.
- Save STR/DEX/CON mengikuti bentuk; healing spell mengisi HP beast; potion dan berry diblokir saat jadi beast.
- Prone: melee advantage, jauh disadvantage; bangun memakai setengah gerak.
- run_balance.gd disesuaikan: bot memilih Wolf dan menekan EAT pada pop up berry.

## Perlu keputusan director
1. Black Bear CR 1/2. SRD 5.1 baru membolehkan di druid level 4 (level 2 maksimal CR 1/4). Dipasang sesuai permintaan; jauh lebih kuat dari tiga lainnya.
2. Banyak berry sekaligus adalah aturan buatan (SRD: 1 berry per bonus action). Dengan 10 berry bisa pulih 10 HP, lebih besar dari rata-rata potion (7 HP).
3. Hidden tetap aktif walaupun musuh sudah bisa melihat (perilaku lama). Mau dibuat hilang saat ketahuan?

## Catatan untuk owner lain
- DEV-2: potret di kartu HUD masih druid dan bar HP masih hijau saat jadi beast.
- DEV-4: belum ada tes permanen untuk TK-006. Balance Boar, Panther, Bear belum diukur.

## Checklist tes director
1. Buka editor sekali supaya gambar di-import.
2. Druid level 2: coba empat bentuk, cek token, HP, AC, gerak.
3. Boar / Panther: gerak 4 petak lurus ke depan musuh, lalu ATTACK.
4. Dua musuh dalam jangkauan: ATTACK, tekan < >.
5. Luka beberapa HP, BONUS ACTION > BERRY, atur jumlah, EAT.
6. Di HP: cek panel ATTACK dan pop up berry tidak terpotong.

## Commit
Ekstrak zip ke root folder project, buka editor sekali, lalu:
```
git add scripts/main/main.gd scripts/main/combat_hud.gd tests/run_balance.gd docs/laporan/LAPORAN_TK-006_DEV-1.md assets/art/characters/forms/*.import
git commit -m "[DEV-1][TK-006] wild shape 4 bentuk, tameng AC, target attack, pop up berry, hide transparan"
git push
```
