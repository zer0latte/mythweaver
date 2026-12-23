# LAPORAN T-009: Hapus bonus jangkauan Elf (B2)

**ID:** T-009 | **Akun:** DEV-3 | **Tanggal:** 23 Des 2026
**File diubah:** `scripts/systems/game_manager.gd` (belum diterapkan di repo, menunggu user paste)
**Hasil tes user:** belum | **Commit:** belum (saran: `[DEV-3][T-009] hapus bonus jangkauan Elf`)

## Perubahan
`RACE_COMBAT_PROFILES` → `"Elf"`, baris 100:

```gdscript
# sebelum
		"ac_bonus": 0, "range_bonus": 1,
# sesudah
		"ac_bonus": 0, "range_bonus": 0,
```

## Checklist tes
- [ ] Fighter Elf: RANGE 1, hanya bisa menyerang musuh yang bersebelahan.
- [ ] Ranger Elf / kelas jarak jauh Elf lain: RANGE turun 1 dari sebelumnya.
- [ ] Elf tetap dapat +1 attack.
- [ ] Fighter Human tidak berubah.

## Keputusan baru
Bonus jangkauan Elf dihapus untuk semua kelas (menjawab "menunggu keputusan user" di antrean tiket).

## Sisa / risiko
- Kelas jarak jauh Elf ikut kehilangan +1 jangkauan.
- Repo bisa di-clone tanpa login, jadi kemungkinan besar public, padahal handoff menyebut private. Perlu dicek user.
