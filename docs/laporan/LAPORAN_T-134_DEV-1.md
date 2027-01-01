# LAPORAN T-134 - DEV-1 (kamera center + efek hit per senjata)

- Tanggal: 1 Jan 2027
- Basis: commit ec54b41. Godot 4.8 stable Linux, headless.
- File diubah: scripts/main/main.gd
- Hasil tes: run_tests 81 tes / 1821 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0.
- Cek tambahan (script sementara, di luar repo): 58 pemeriksaan, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-1][T-134] kamera ikut pemain, efek hit per senjata, HP bar turun saat serangan sampai"

## Kamera
- Penyebab: kamera tidak ikut saat pemain berjalan, dan batas geser peta menahan token di tepi agar tidak bisa ke tengah.
- Sekarang kamera mengikuti token selama berjalan, dan petak mana pun bisa berada di tengah layar.
- Akibatnya: saat unit di tepi peta, sebagian layar di luar peta terlihat kosong. Geser manual juga jadi lebih longgar.

## Efek hit (hanya saat kena)
| Efek | Dipakai oleh |
|---|---|
| Slash (tiga goresan) | greatsword, greataxe, longsword, scimitar: Fighter, Barbarian, Paladin, Goblin Scout, Goblin Boss, Maren |
| Tusuk | rapier, shortsword, gigitan serigala: Rogue, Bard, Skeleton Warrior, Bram |
| Blunt (gelombang benturan) | quarterstaff, greatclub, warhammer, pukulan tangan kosong: Monk, Cleric, Druid |
| Panah menancap | longbow, shortbow, crossbow: Ranger, Goblin Archer, Skeleton Archer |
| Cipratan sihir (warna sesuai spell) | cantrip dan spell damage: Sorcerer, Warlock, Wizard |

- Cantrip sebagai serangan biasa sekarang menembakkan bola sihir, bukan anak panah.
- HP bar (di token dan di kartu HUD) turun saat serangan sampai, termasuk pukulan yang mematikan. Data HP di aturan tidak berubah waktunya.

## Catatan
- Senjata Bram tidak ada di database; gue anggap tombak (1d6+1). Maren dianggap pedang.
- DEV-3: jenis efek per musuh dan NPC masih tabel UNIT_HIT_KIND di main.gd. Musuh baru tanpa entri memakai panah (jarak jauh) atau slash (melee). Sebaiknya nanti jadi kolom di enemy_database.gd / ally_database.gd.
- Teks pesan di atas layar dan suara masih muncul saat serangan dimulai.
- Belum dicoba di perangkat Android.
