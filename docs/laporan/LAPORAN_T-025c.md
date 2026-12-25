# LAPORAN T-025c: Opportunity attack, Disengage, Dash

| ID | Akun | Tanggal | Commit basis |
|---|---|---|---|
| T-025c | DEV-1 (Claude) | 2026-12-25 | b1a6dcc |

- File diubah: scripts/main/main.gd saja
- Commit: belum
- Hasil tes user: belum

## Perubahan
- Opportunity attack dua arah: keluar dari tile yang menempel memicu 1 serangan melee sebelum melangkah. 1 reaction per unit, kembali di awal giliran sendiri. Otomatis (tanpa prompt).
- Preview jalur memberi peringatan "Opportunity attack!".
- Mati kena OA: pemain berhenti di tile asal lalu DEFEAT. Musuh terakhir mati kena OA pemain: VICTORY.
- Dash (Action): gerak bertambah sebesar movement. Disengage (Action): gerak giliran ini tidak memicu OA.
- Goblin memakai Nimble Escape (bonus action Disengage) bila jalurnya keluar dari jangkauan pemain.
- build_hud_state()["actions"] = [{id, name, enabled, reason}], id: attack, dash, disengage. Perintah: "ability:<id>".
- Status line: "Attack: ..." jadi "Action: ...", dan total gerak ikut naik saat Dash.
- Pintasan PC sementara: F = Dash, G = Disengage.
- Gerak musuh dipindah ke move_enemy(enemy, path, stop_in_range), siap dipakai T-025d (mundur: stop_in_range = false).

## Tes AI (headless, Godot 4.8)
- run_tests.gd: 55 tes, 900 pemeriksaan, Gagal 0
- run_stat_tests.gd: 12 tes, 5704 pemeriksaan, Gagal 0
- Tes sementara T-025c (tidak ikut repo): 10 tes, 34 pemeriksaan, Gagal 0
- Belum dites di HP dan belum dilihat tampilannya di layar.

## Checklist tes user (Windows, Fighter Human)
1. Tempel Goblin. Pilih tile yang menjauh: preview menulis "Opportunity attack!".
2. CONFIRM: Goblin menyerang sekali sebelum lu pindah, pesan "GOBLIN SCOUT OPPORTUNITY ...".
3. Geser tapi tetap menempel: tidak ada serangan.
4. Tempel Goblin, tekan G, lalu menjauh: tidak ada serangan, tombol ACTION mati.
5. Giliran berikutnya, tekan F: tulisan jadi "Moves left: 12/12", dan bisa jalan lebih dari 6 tile.
6. Setelah menyerang, F dan G ditolak.
7. Setelah menyerang, menjauh dari Goblin: tetap kena OA.
8. Tempel Archer lalu menjauh: tidak ada serangan.
9. END TURN lalu cek: gerak kembali 6, ACTION aktif lagi.

OA milik pemain ke musuh belum bisa dites manual: AI sekarang tidak pernah menjauh. Baru terlihat setelah T-025d.

## Pilihan DEV-1 (bisa diubah)
- Hanya unit attack_range 1 yang bisa OA. SRD mengizinkan unarmed strike atau senjata melee cadangan (Skeleton SRD punya shortsword), tapi data game belum punya itu.
- OA tanpa prompt "pakai reaction?" supaya alur di HP tidak terputus.
- Goblin ditentukan lewat NIMBLE_ESCAPE_IDS di main.gd karena enemy_database belum punya field trait.

## Tiket untuk DEV-2 (T-025c-HUD)
combat_hud.gd: isi submenu ACTION dari state["actions"], sama seperti bonus_actions (tombol menekan "ability:<id>", tampilkan reason, disabled bila enabled=false), menggantikan tombol ATTACK tetap. Tombol ACTION utama tetap ikut action_enabled. Sampai ini selesai, Dash dan Disengage tidak bisa dipakai di HP.

## Sisa / risiko
- DEV-4: tambahkan tes OA, Dash, Disengage ke tests/.
