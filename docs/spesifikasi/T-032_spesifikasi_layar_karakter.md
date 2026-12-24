# T-032 - Spesifikasi layar buat karakter (HP, landscape)
DES-1, 24 Des 2026. Sumber: SRD 5.1/5.2.1, T-021, T-027, stat_builder.gd (repo cab8414). Semua keputusan sudah disetujui user.

## 1. Alur
Race -> Class -> Ability Score -> Identity -> Summary
(Alur UI v1 di Style Bible belum punya Ability Score; ditambahkan atas permintaan user.)

## 2. Kerangka (kanvas 1280x720)
- Margin samping 32 (lebih bila ada notch). Header 80: judul + indikator 5 langkah. Konten 540. Footer 100: BACK kiri, NEXT kanan.
- Tombol minimal tinggi 88 px (kira-kira 48 dp di HP). Teks isi minimal 22 px, judul 32 px. Semua teks pakai tr().
- Konten Ability Score dan Summary 3 kolom (Race, Class, dan Identity punya layout sendiri): Pilihan 520 | Detail 380 | Potret 284 (bingkai 284x426, rasio 2:3), jarak 16.
- NEXT nonaktif sampai pilihan lengkap, dengan alasan singkat di sampingnya ("Choose 2 skills").
- BACK dan tombol back Android = langkah sebelumnya, pilihan tetap tersimpan. Di langkah 1: konfirmasi lalu ke menu.
- Panel detail boleh digulir; tombol pilihan tidak perlu digulir.

## 3. Potret
- Aset 512x768 (kartu); token bulat 512x512 dipotong dari gambar yang sama, wajah di sepertiga atas.
- Data: {id, path, race, class, gender, face_center}. Potret belum ada = siluet + nama race/class.
- Race: kartu memakai contoh potret. Class: emblem. Ability Score: kolom potret menampilkan contoh potret race (bukan pilihan pemain).
- Identity: baru di sini pemain memilih gender dan potret (sesuai race). Summary: potret pilihan + token.

## 4. Layar
### Race
- Carousel kartu 9 race (ukuran dan gerak sama dengan Class) di kiri 820, panel detail 380 di kanan: bonus ability, speed, size, traits.
- Kartu berisi contoh potret race dan nama. Contoh selang-seling: Dragonborn M, Dwarf F, Elf M, Gnome F, Half-Elf M,
  Half-Orc F, Halfling M, Human F, Tiefling M. Ini hanya contoh, TIDAK memilih gender.
- Pilihan tambahan muncul di panel detail:
  - Half-Elf: 2 ability (+1, selain CHA) dan 2 skill.
  - Dragonborn: jenis naga (10 pilihan SRD, menentukan jenis damage).
  - High Elf: 1 cantrip Wizard - disembunyikan sampai sistem spell ada.
- Small + senjata heavy: tampilkan peringatan disadvantage di Class dan Summary.

### Class (carousel kartu)
- Kiri 820: carousel 12 class. Kartu tengah 260x390 (terpilih, bingkai antique gold), kiri-kanan 180x270 (redup), panah 88 px.
- Geser atau ketuk panah/kartu samping; berputar tanpa ujung. Kartu di tengah = class terpilih. Indikator "3/12".
- Isi kartu: emblem class (bukan potret), nama class, ability utama.
- Emblem: 12 file assets/art/ui/emblems/emblem_<class>.png (huruf kecil), 512x512 transparan, tanpa teks, gaya antique gold yang seragam.
  Motif: barbarian kapak, bard lute, cleric matahari, druid daun, fighter pedang-perisai, monk kepalan, paladin perisai bersayap,
  ranger busur, rogue belati, sorcerer api, warlock mata, wizard buku. Sebelum ada: inisial class.
- Kanan 380: panel detail bertab Info (hit die, saving throw, armor, senjata awal, fitur level 1) | Skills.
- Skills: pilih sesuai jumlah class (T-027). Skill dari race tampil terkunci. Rogue: lalu pilih 2 Expertise.
- Ganti class mereset skill class dan Expertise. Indikator "Skills 0/2" tetap terlihat walau tab Info terbuka.
- Subclass level 1 (Cleric, Sorcerer, Warlock) otomatis karena SRD hanya memuat satu; tampil sebagai info.
- Fighting Style, Favored Enemy, Natural Explorer, cantrip/spell: ditambah saat fiturnya berfungsi.

### Ability Score (kolom Pilihan + Detail digabung, 916; potret tetap)
- Tab metode: Standard Array | Point Buy | Random.
- 6 kartu sejajar (lebar 144): nama, skor dasar, bonus race, total, modifier.
- Standard/Random: ketuk dua kartu untuk menukar. Point Buy: tombol - / + (masing-masing 88 px) dan "Points: n/27".
- Random: tombol ROLL, lalu "REROLL (n left)". Animasi 1,2 detik, bisa dilewati.
- Di bawah kartu: pratinjau HP, AC, attack bonus, damage.
- Ganti class: Standard Array diisi ulang; Point Buy dan Random tetap. Ganti race: hanya bonus yang berubah.
- Jatah lempar ulang tidak kembali saat BACK atau ganti tab.

### Identity
- Potret terbelah: layar dibagi dua, Male di kiri dan Female di kanan (masing-masing 600x436), potret 290x436 sesuai race.
- Ketuk satu sisi = pilih gender + potret. Sisi terpilih terang berbingkai gold, sisi lain redup. Awalnya belum ada yang dipilih.
- Bila ada lebih dari 1 potret untuk race + gender: panah kecil (area sentuh 88 px) di bawah potret.
- Kolom nama (tinggi 88) di atas kedua potret agar tidak tertutup keyboard Android. RANDOM NAME menyusul.
- NEXT aktif bila gender terpilih dan nama sah.
- DIPUTUSKAN: gender Male / Female, hanya untuk potret dan narasi, tanpa efek angka.
- DIPUTUSKAN: nama wajib diisi, 2-16 karakter, default kosong.
  - Boleh: huruf A-Z/a-z, angka 0-9, spasi, titik (.), hyphen (-), underscore (_). Karakter lain ditolak.
  - Spasi di awal/akhir dipangkas sebelum dicek dan disimpan. Harus memuat minimal 1 huruf atau angka.
  - Regex sesudah dipangkas: ^(?=.*[A-Za-z0-9])[A-Za-z0-9 ._-]{2,16}$
  - Pesan: "Use 2-16 letters, numbers, spaces, . - _"
- DIPUTUSKAN: potret bertag race + gender (target 2 per race, total 18). T-038 jadi 3 potret pertama, diberi tag race + gender.

### Summary
- Potret, token, nama, race, class, level 1.
- 6 ability + modifier; HP, AC, initiative (mod DEX), proficiency +2, saving throw, skill, speed (ft dan tile), senjata, armor.
- Ketuk kelompok untuk kembali ke langkahnya. Tombol utama: BEGIN ADVENTURE.
- DEFENSE dan ATTACK lama tidak ditampilkan.

## 5. Untuk developer
- Angka dari StatBuilder.build(class, race, 1, base_scores, race_choices); validasi check_scores(). Jangan hitung ulang di UI.
- Satu instance StatBuilder per karakter baru (menyimpan hasil random).
- Perlu simpan di player_data: name, gender, portrait_id, abilities, skills, expertise, race_choices (tiket DEV-3).
- Ketergantungan: data dragon ancestry (DEV-3), potret (GPT-1), 12 emblem (GPT-4). Layar (DEV-2) bisa jalan dengan siluet.
- Ditunda: background, alignment, bahasa, tool proficiency.

## Kriteria selesai
- [ ] 5 langkah bisa maju/mundur tanpa kehilangan pilihan
- [ ] Semua kombinasi 9 race x 12 class sampai Summary dengan angka sama dengan StatBuilder
- [ ] NEXT terkunci bila pilihan wajib belum lengkap
- [ ] Carousel bisa digeser dan diketuk; kartu tengah selalu sama dengan class terpilih
- [ ] Contoh potret di Race tidak mengisi gender
- [ ] Skill tidak bisa dobel
- [ ] Nama dengan karakter terlarang, hanya tanda baca, atau di luar 2-16 karakter ditolak
- [ ] Di HP: tidak ada teks/tombol terpotong, keyboard tidak menutup nama
