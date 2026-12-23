# LAPORAN T-013: enemy_database.gd (Goblin + 1 musuh ranged)

**ID:** T-013 | **Akun:** DEV-3 | **Tanggal:** 23 Des 2026 | **Commit basis:** 0923fd3
**File diubah:** `scripts/data/enemy_database.gd` (baru) | **Commit:** belum | **Hasil tes user:** belum

## Isi
| Kunci | Nama | HP | Attack | Defense | AC | Range (tile) | Movement (tile) |
|---|---|---|---|---|---|---|---|
| goblin_scout | Goblin Scout | 12 | 4 | 1 | 13 | 1 | 3 |
| skeleton_archer | Skeleton Archer | 13 | 4 | 1 | 13 | 4 | 3 |

Belum disambungkan ke combat. Tidak ada file lain yang diubah.

## Sumber dan adaptasi Skeleton
- Dari SRD 5.1 (versi 2014): AC 13, HP 13, Shortbow +4 to hit, range 80/320 ft, speed 30 ft.
- Diadaptasi: range 16 tile jadi 4 (peta hanya 18x12, sama dengan kelas jarak jauh pemain); movement 6 jadi 3 (setara Goblin); defense 1 adalah angka game, bukan SRD.
- Nama "Skeleton Archer" adalah label game untuk Skeleton SRD.
- Belum dimasukkan: damage 1d6+2 (damage dice setelah Playtest 0), shortsword, vulnerability/immunity, darkvision.

## Tes AI
Godot 4.8 headless: skrip termuat dan kedua entri terbaca.

## Checklist tes user
- [ ] Buka project di Godot: tidak ada error pada `enemy_database.gd`.
- [ ] F5: combat berjalan seperti biasa.
- [ ] Commit `enemy_database.gd` beserta `.uid` yang dibuat Godot. Saran pesan: `[DEV-3][T-013] tambah enemy_database`

## Untuk T-005 (DEV-1)
- Ambil data dengan `ENEMY_DATABASE["skeleton_archer"].duplicate(true)` (isi const read-only), lalu tambahkan `grid_position`.
- Gaya serang ranged (suara, line of sight) belum ada di data; sepakati nama field di tiket bila dibutuhkan.

## Keputusan baru
Tidak ada dari user. Angka adaptasi di atas pilihan DEV-3, bisa diubah.
