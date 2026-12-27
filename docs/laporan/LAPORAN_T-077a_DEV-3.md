# LAPORAN T-077a simpan/muat | DEV-3
File: scripts/systems/game_manager.gd (taruh menimpa file lama). Hanya tambahan, tidak ada kode lama yang diubah.

## Isi
- save_game() -> bool, load_game() -> bool, has_save() -> bool, delete_save(). Satu slot: user://savegame.dat.
- Disimpan: class, race, karakter, level, player_data (HP, slot), inventory, adventure_scene_id, player_first, Second Wind.
- Second Wind dibaca/ditulis ke static var wind_spent_entering di main.gd (main.gd tidak diubah).
- File tidak ada / rusak / versi beda: has_save() dan load_game() = false, data permainan tidak berubah, tidak crash.

## Tes (Godot 4.8 Linux headless)
- Tes sementara simpan/muat (semua class, file kosong, sampah, terpotong, isi kurang, hapus): Gagal 0. Pesan ERROR "Variant" di konsol saat membaca file sampah adalah normal.
- run_tests: 65 tes, Gagal 1 (test_02 jarak archer, sudah diketahui: T-117). run_stat_tests: Gagal 0.
- User: belum tes (belum ada tombol; menunggu T-077b).

## Catatan DEV-2 (T-077b)
- save_game() hanya jalan bila adventure_active dan adventure_scene_id terisi.
- Sesudah load_game() == true, pindah ke prologue.tscn atau main.tscn sesuai tipe scene adventure_scene_id (cek apakah prologue sudah mengalihkan scene combat).
- delete_save() dipanggil saat ending saja, bukan di reset_game() (menu juga memanggilnya).

## Catatan DEV-4
- Sebelum tes yang memanggil save/load, set GameManager.save_path ke file lain supaya save pemain tidak tertimpa.

## Temuan (belum diubah)
- reset_game() / start_new_adventure() tidak mengosongkan wind_spent_entering. Dari membaca kode: Second Wind bisa sudah terpakai di adventure baru setelah keluar ke menu. Perlu tiket (PM).

## Commit
git pull
git add scripts/systems/game_manager.gd docs/laporan/LAPORAN_T-077a_DEV-3.md
git commit -m "T-077a: simpan/muat satu slot di GameManager"
git push
