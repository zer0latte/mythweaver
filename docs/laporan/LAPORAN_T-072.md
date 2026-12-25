# LAPORAN T-072: encounter E1-E3

| ID | Akun | Tanggal | Commit basis |
|---|---|---|---|
| T-072 | DEV-1 (Claude) | 2026-12-25 | b3dd8ac |

- File diubah: scripts/main/main.gd saja
- Commit: belum
- Hasil tes user: belum

## Perubahan
- Musuh diambil dari AdventureData.SCENES[id]["enemies"] sesuai GameManager.adventure_scene_id. Posisi awal per encounter ada di ENCOUNTER_SETUP (main.gd).
- E3: BOSS_00 dan BOSS_01 tampil sebelum combat (tombol CONTINUE). Input combat terkunci selama itu.
- Kalah: DEFEAT_01 + RETRY / MAIN MENU.
- player_first dipakai di E2, tetap berlaku saat RETRY, direset setelah menang.
- Menang: CONTINUE, id = next, pindah ke prologue.tscn. next "" = main menu.
- Goblin Boss (SRD 5.2.1): 2 serangan per giliran, Nimble Escape, token sendiri.
- Second Wind yang sudah dipakai di E1 tetap terpakai di E2 (tidak ada rest), pulih setelah S5.
- Tanpa adventure (id "" atau bukan combat): combat lama.

## Level 2 dan long rest
Bukan di tiket ini (v62): logikanya di T-087 (sudah di-push), yang memanggil long_rest() dan level_up_to(2) adalah layar S5 (T-073).

## Tes AI (headless, Godot 4.8)
- run_tests.gd: 55 tes, 900 pemeriksaan, Gagal 0
- run_stat_tests.gd: 12 tes, 5704 pemeriksaan, Gagal 0
- Tes sementara T-072 (tidak ikut repo): 6 tes, 43 pemeriksaan, Gagal 0
- Layar naskah bos dan token bos dilihat lewat screenshot 1280x720. Belum dites di HP.

## Checklist tes user
Sampai T-073 jadi, uji lewat DEBUG_SCENE_ID di bagian atas main.gd: isi "E1", "E2", atau "E3", buka main.tscn, tekan F6. Class yang dipakai: Warrior Human level 1.
1. E1: hanya 1 Goblin Scout.
2. E2: Goblin Scout + Skeleton Archer.
3. E3: dua baris naskah dulu, CONTINUE, baru bos (HP 21, AC 17). Bos menyerang dua kali.
4. Kalah di E mana pun: kalimat lentera + RETRY mengulang encounter yang sama.
5. Menang: tombol CONTINUE pindah ke layar prolog lama (wajar, T-073 belum ada).
6. Kosongkan lagi: DEBUG_SCENE_ID = "". Jalankan game biasa: combat lama (2 musuh) seperti sebelumnya.
7. Jangan commit sebelum langkah 6.

## Pilihan DEV-1 (bisa diubah)
- RETRY mengisi HP penuh (perilaku update_character_data dari T-087).
- Goblin Boss: tambahan 1d4 saat advantage (5.2.1) tidak dipasang, karena bos belum punya sumber advantage. Redirect Attack tidak relevan (tidak ada sekutu).
- Fitur class level 2 (Action Surge, Cunning Action, Reckless Attack) tidak dipasang, mengikuti v62. Sebelumnya di sesi ini user memilih memasangnya; perlu dipastikan PM.

## Untuk DEV-2 (T-073)
- Belum ada yang mengisi adventure_scene_id saat adventure baru (start_new_adventure mengosongkannya). prologue.gd perlu mengisi "S2" bila id kosong. Tanpa ini alur tutorial tidak pernah mulai.
- Sampai T-073 jadi, prologue lama mengarah ke main.tscn; id non-combat di sana menjalankan combat lama.

## Sisa / risiko
- DEV-4: tambahkan tes encounter, naskah bos, menang/kalah.
- Keseimbangan E3 untuk class HP rendah belum diuji (bos 2 serangan, +4, 1d6+2).
- Nama peta di HUD masih "Hollow Stone Pass" untuk ketiga encounter.
