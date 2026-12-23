# LAPORAN T-012 - DEV-4 (QA)

- Tanggal: 23 Des 2026
- Tujuan: checklist regresi combat + tes headless untuk perilaku saat ini
- Commit basis: cee685e
- File diubah (baru): tests/run_tests.gd, tests/README.md, tests/CHECKLIST_REGRESI.md, laporan ini. Kode produksi tidak diubah.
- Ringkasan: 19 tes (84 pemeriksaan) mencakup data karakter, awal giliran, pathfinding, gerak, input tap/keyboard/geser, serangan, giliran musuh, Back Android, victory/defeat, restart, main menu. Termasuk penguncian T-007 dan T-009.
- Tes AI: Godot 4.8 headless di Linux, 84/84 lolos, 5 kali berturut-turut. Uji rusak sengaja pada salinan (bonus range, tap radius, pengurangan gerak, script error) membuat tes gagal.
- Hasil tes user: belum dites (perintah Windows di README juga belum dicoba)
- Commit: belum; pesan: "[DEV-4][T-012] checklist dan tes regresi combat"
- Keputusan baru dari user: tidak ada
- Sisa kerja & risiko:
  - Visual, suara, sentuhan, dan pinch tetap harus dites manual.
  - B1 belum diuji otomatis; ditambahkan bersama T-005.
  - T-008: kalau nama variabel/fungsi main.gd berubah, DEV-4 perlu menyesuaikan tes.
- Butuh dari departemen lain:
  - DEV-5: `export_presets.cfg` memakai `all_resources`, jadi tests/ kemungkinan ikut masuk APK. Saran: `exclude_filter="tests/*"`.
  - DEV-1: jalankan tes sebelum dan sesudah T-008.
