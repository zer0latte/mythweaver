# PANDUAN TIM MYTHWEAVER

## A. Pasang sekali
1. Ekstrak zip ke root folder project (hasilnya folder docs/).
2. Keluarkan APK dari Git:
```
git rm --cached MYTHWEAVER0.4.1A.apk MYTHWEAVER0.4.1A.apk.idsig
```
3. Pastikan .gitignore berisi *.apk dan *.idsig.
4. Jalankan `git add .`, cek `git status`, lalu:
```
git commit -m "PM T-001b: docs tim v33, keluarkan APK"
git push
```
5. Buat profil browser: PM, DEV-1, QA, DESIGN. Hubungkan GitHub di akun Claude masing-masing.

## B. Kalimat pembuka tiap akun
Claude (GitHub terhubung):
```
cast resume, saya akun [KODE], tiket [ID]. Baca repo zer0latte/mythweaver, mulai dari docs/HANDOFF.md.
Kerjakan hanya wilayah peranmu. Di akhir, buat LAPORAN sesuai docs/laporan/contoh/.
```
ChatGPT (lampirkan HANDOFF.md dan file terkait):
```
Saya akun [KODE], tiket [ID]. Baca handoff terlampir, kerjakan hanya wilayah peranmu,
dan akhiri dengan LAPORAN sesuai contoh terlampir.
```

## C. Siklus tiap tiket
1. PM memberi tiket.
2. Buka akun pemilik peran, pakai chat baru per tiket.
3. Pasang hasilnya, lalu tes.
4. Simpan laporan ke docs/laporan/ (bukan folder contoh).
5. Commit "[KODE][ID] ringkasan", push.
6. Kirim laporan ke PM. Hanya PM yang mengubah HANDOFF.md.

## D. Hemat limit
- Satu chat untuk satu tiket.
- Lampirkan hanya file yang dibutuhkan.
- Saat limit hampir habis, minta LAPORAN dulu, lalu pindah ke akun cadangan (tabel 0B).

## E. Urutan berikutnya
| Urutan | Tiket | Akun |
|---|---|---|
| 1 | T-001b bersihkan APK | user |
| 2 | T-002 audit kode | DEV-4 |
| 2 (paralel) | T-003 master reference | DES-1 lalu GPT-1 |
| 3 | T-004 Second Wind | DEV-1 (+DEV-3 bila perlu) |
| 4 | T-005 musuh ke-2 + targeting | DEV-1 |
| 5 | T-006 Credits, token, build | DEV-5 (+DEV-2) |
