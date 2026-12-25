# LAPORAN T-075: spell di combat

| ID | Akun | Tanggal | Commit basis |
|---|---|---|---|
| T-075 | DEV-1 (Claude) | 2026-12-25 | b2a76f1 |

- File diubah: scripts/main/main.gd (spell_database.gd hanya dibaca), laporan ini
- Commit: "[DEV-1][T-075] spell di combat" (dikirim sebagai patch, belum di-push)
- Hasil tes user: belum

## Perubahan
- ACTION > SPELLS (sisa/total slot) berisi spell class, maksimal 4 tombol per halaman (MORE untuk berikutnya). X / BACK menutup.
- Pilih spell, tap musuh lain untuk ganti target, lalu CAST atau CANCEL. Area Burning Hands / Thunderwave digambar di peta.
- Slot berkurang dan habis; cantrip tetap bisa. Slot pulih lewat long_rest() / Restart. Sisa slot tampil di kartu pemain.
- Spell attack (d20 + bonus vs AC), saving throw, auto hit, heal, area, dorong, concentration (Bless, Hunter's Mark), slow, advantage/disadvantage.
- Shield dan Hellish Rebuke otomatis (bisa dimatikan di halaman SPELLS). Berbagi 1 reaction dengan opportunity attack.
- Aturan SRD: sesudah spell bonus action, spell lain di giliran itu hanya cantrip.
- Serangan senjata ikut efek Bless, Hunter's Mark, Guiding Bolt.
- Non-spellcaster (termasuk Paladin/Ranger level 1): menu tidak berubah.

## Daftar per class
| Class | Spell |
|---|---|
| Wizard, Sorcerer | Ray of Frost, Magic Missile, Burning Hands, Thunderwave, Shield |
| Cleric | Sacred Flame, Cure Wounds, Guiding Bolt, Bless, Healing Word |
| Bard | Vicious Mockery, Cure Wounds, Thunderwave, Healing Word |
| Druid | Produce Flame, Cure Wounds, Thunderwave, Healing Word |
| Warlock | Hellish Rebuke |
| Paladin (lv 2) | Cure Wounds, Bless |
| Ranger (lv 2) | Cure Wounds, Hunter's Mark |

Fire Bolt dan Eldritch Blast tetap lewat ATTACK.

## Tes AI (Godot 4.8 headless)
- run_tests.gd: 55 tes, 900 pemeriksaan, Gagal 0
- run_stat_tests.gd: 12 tes, 5704 pemeriksaan, Gagal 0
- Tes sementara spell (tidak ikut repo): 13 tes, 157 pemeriksaan, Gagal 0
- Menu spell dan konfirmasi area dilihat lewat screenshot 1280x720. Belum dites di HP.

## Checklist tes user
1. Wizard: ACTION > SPELLS (2/2). Magic Missile > CAST: kena pasti, slot 1/2.
2. Pakai 2 slot: Magic Missile abu-abu "No spell slots", Ray of Frost tetap bisa.
3. Burning Hands: area oranye tampil, CANCEL tidak memakai slot.
4. Wizard kena serangan yang selisihnya di bawah 5 dari AC: muncul "SHIELD!", slot berkurang. AUTO OFF: tidak terpakai.
5. Cleric terluka: Healing Word (bonus), lalu Guiding Bolt ditolak, Sacred Flame boleh, ATTACK boleh.
6. Cleric: Bless, lalu serang: angka bonus naik 1-4.
7. Warlock kena serangan: Hellish Rebuke otomatis, slot 0.
8. Fighter: menu ACTION tetap ATTACK, DASH, DISENGAGE.
9. Paladin/Ranger level 2 (lewat adventure sesudah S5): tombol SPELLS muncul.

## Pilihan DEV-1 (menyimpang / disederhanakan)
- Semua spell yang disetujui untuk class langsung tersedia; batas known/prepared SRD belum ada (Sorcerer SRD level 1 hanya kenal 2 spell level 1).
- Spell bonus action dan reaction ada di halaman SPELLS, bukan menu BONUS ACTION, karena tests/ mengunci Wizard dan Cleric tanpa bonus action.
- Heal dan Bless hanya untuk diri sendiri (belum ada sekutu). Magic Missile: 3 proyektil ke 1 target.
- Bless 10 ronde; Bless dan Hunter's Mark berakhir saat combat selesai.
- Saving throw musuh ada di main.gd (ENEMY_SAVES) karena enemy_database belum menyimpannya.

## Usulan tiket
- DEV-3: pindahkan ENEMY_SAVES ke enemy_database; tambah use_spell_slot() di game_manager (sekarang main.gd menulis player_data["spell_slots"] langsung); data spell known/prepared.
- DEV-2 (T-076 HUD v2): submenu yang bisa digulir, spell bonus action pindah ke BONUS ACTION.
- DEV-4 (T-071): tes spell; longgarkan test_30 dan test_35 bila spell bonus dipindah.

## Sisa / risiko
- Keseimbangan E3 dengan spell belum diuji.
- Sacred Flame "abaikan cover" tidak berpengaruh: cover belum ada.
