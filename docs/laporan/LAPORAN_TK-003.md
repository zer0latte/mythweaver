# LAPORAN TK-003: Review Lore "The Lantern of Ashford Keep"
**Akun:** PM-2 · **Tanggal:** 27 Desember 2026 · **Narasi:** `LORE_ASHFORD_v3.md`

## Keputusan director
- Alur: gerbang desa → desa dan kantor Maren → jalan ke keep → dalam keep → menara.
- Petualang membawa lembar quest dari guild kota.
- Kesatria dan prajurit kekurangan personel karena menjaga Ashford dan desa sekitar.
- Necromancer menjadi dalang; ingin memanggil lich dengan pedang Warden Pertama sebagai persembahan.
- Lentera menghalau goblin, flame-stone bahan bakarnya, pedang menahan arwah dan undead.
- Pedang berada di crypt bersegel; pendant Maren kuncinya dan meredup setelah lentera menyala.
- Persuasion: berhasil dapat 1 potion, bisa dipakai di Adv 2.
- Perception: gagal disergap 3 musuh, berhasil 2 musuh.
- Altar ritual di kuil tua di hutan timur.
- Judul Adv 2: Rite of the Death Servant.

## Tambahan PM-2 (disetujui)
Prajurit bernama Bram; Maren menyusul di api unggun; pendant berpendar sejak awal; menara utuh karena sihir; goblin boss memegang flame-stone; necromancer disebut "Si Jubah"; kuil lebih tua dari keep; kalimat ending seratus malam dipertahankan.

## Perubahan terhadap game
| Bagian | Perubahan | Kerja |
|---|---|---|
| Pembuka | Gerbang desa saat senja | Ganti `02_gate` |
| Desa | Adegan baru | View desa |
| Kantor Maren | Adegan baru + Persuasion | Latar, logika hadiah |
| E1 | Di jalan menuju keep | Map E1 |
| E2 | Jumlah musuh ikut Perception | Logika encounter |
| Ending | Pendant padam | Adegan pendant |

## Belum dicek / belum dikerjakan
- Perilaku cek Perception di kode saat ini.
- Dukungan potion terbawa antar adventure dan sistem hadiah.
- `docs/ALUR_ADVENTURE_TUTORIAL.md` masih usang.
- Naskah Inggris dan aset (aset disesuaikan director).
- Adv 2 baru berupa pembuka dan kerangka.

## Jarak skala D&D (usulan PM-2, menunggu persetujuan)
Rincian ada di bagian 3 narasi. Angka kunci: kota–Ashford 2 hari; Ashford–keep 1 mil; Ashford–Kuil Tua 9 mil (±5 jam); radius lentera 6 mil; 1 kotak combat = 5 kaki. Ukuran grid dan jarak gerak di kode belum dicek.
