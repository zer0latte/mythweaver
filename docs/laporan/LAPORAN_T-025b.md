# LAPORAN T-025b: initiative, turn order, disadvantage jarak jauh (C4)

**ID:** T-025b | **Akun:** DEV-1 | **Tanggal:** 24 Des 2026 | **Commit basis:** e629a3c
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
- Initiative d20 + mod DEX sekali di awal combat; musuh dengan id sama berbagi lemparan.
- Urutan dari tertinggi dan tetap; seri: mod DEX lebih tinggi dulu, masih seri pemain dulu.
- Musuh yang lebih tinggi bergiliran sebelum pemain pada ronde 1. "TURN n" sekarang berarti ronde.
- Ticker awal: "Initiative: Warrior 15, Goblin Scout 12, ...".
- C4: serangan jarak jauh (jangkauan > 1) dengan lawan di tile sebelah = disadvantage, untuk pemain dan Archer. Tidak menumpuk dengan penalti senjata heavy.

## Untuk DEV-2 (chip turn order)
- `build_hud_state()["round"]`: int.
- `["turn_order"]`: `[{id, name, side, initiative, active}]` sesuai T-027; `side` = "player" / "enemy"; hanya unit hidup, sudah urut.
- `id`: "player" atau "goblin_scout#0" (angka = indeks musuh). Tap chip untuk fokus kamera butuh command baru; sepakati di tiket.

## Tes AI (Godot 4.8 headless, Linux)
- `run_tests.gd` **apa adanya: gagal acak (25 dan 39 pada dua kali jalan)**, karena sekarang musuh bisa bergiliran lebih dulu.
- Salinan `run_tests.gd` yang menambah satu baris (`test_player_first = true`): 44 tes, 308 pemeriksaan, Gagal: 0, tiga kali.
- `run_stat_tests.gd`: Gagal: 0.
- Tes sementara initiative dan C4: lolos (urutan, seri, ronde, unit mati, kalah sebelum giliran pertama, disadvantage dua arah).
- Belum diuji: tampilan dan HP.

## Untuk DEV-4 (T-044)
- Tambahkan di `_initialize()`: `load("res://scripts/main/main.gd").test_player_first = true`.
- Kait itu hanya untuk tes; game tidak pernah menyalakannya.
- Tambah tes initiative dan C4.

## Checklist tes user
- [ ] F5: ticker awal menampilkan "Initiative: ..."
- [ ] RESTART beberapa kali: kadang musuh bergerak duluan, kadang pemain
- [ ] Saat musuh duluan: tombol perintah tersembunyi, lalu giliran pemain normal
- [ ] Urutan giliran sama di tiap ronde
- [ ] Ranger dengan musuh menempel: "(disadvantage)" dan dua angka d20
- [ ] Ranger dengan jarak 2 atau lebih: satu angka d20
- [ ] Second Wind, VICTORY, DEFEAT, RESTART normal
- [ ] HP: pesan awal terbaca

## Pilihan DEV-1
- Ticker awal tertimpa hasil giliran musuh bila musuh duluan; urutan akan terlihat permanen setelah chip ada.
- Seri antar musuh: urutan daftar.

## Sisa / risiko
- Chip HUD dan animasi dadu belum ada.
- DEV-3 (T-041): sediakan `dex_mod` di `player_data`. `main.gd` sudah membacanya; tanpa itu dihitung dari standard array, sehingga skor buatan pemain (T-033) tidak terpakai.
- Dengan musuh bisa duluan, keseimbangan level 1 lawan 2 musuh makin berat (belum diputuskan).
