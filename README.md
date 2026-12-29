# UAS Sistem Basis Data — Sistem Pemesanan Bengkel & Servis

Repositori ini berisi artefak proyek akhir (UAS) mata kuliah **Sistem Basis Data** (Program Studi Teknik Informatika, STITEK Bontang) untuk basis data **`db_uas_202512027`**.

- **Penyusun:** Rafki Firdaus Alfandi Syam
- **Database:** `db_uas_202512027` (MariaDB 10.11.16, dump phpMyAdmin 5.2.3)
- **Video Demo:** *(tambahkan tautan YouTube beserta timestamps di sini)*

## Struktur File di Repositori

- `db_uas_202512027.sql` — Dump struktur tabel, relasi *foreign key*, *view*, dan data awal.
- `UML Bengkel & Servis.drawio.png` — Diagram UML / relasi entitas sistem pemesanan bengkel dan servis.
- `Query Laporan 1-5.txt` — Kumpulan query pelaporan (Q1–Q5).

## Ringkasan Skema Database

| Objek | Jenis | Keterangan |
| :--- | :--- | :--- |
| `pelanggan` | Tabel | Data pelanggan (`id_pelanggan`, `nama`, `no_hp` unik, `alamat`) |
| `kendaraan` | Tabel | Data kendaraan milik pelanggan (`plat_nomor` unik, `merk`, `model`, `tahun`) |
| `mekanik` | Tabel | Data mekanik dan status aktif (`aktif`, `cuti`, dll.) |
| `transaksi_servis` | Tabel | Header transaksi servis (`id_kendaraan`, `id_mekanik` nullable, `tanggal_masuk`, `keluhan`, `status`) |
| `item_servis` | Tabel | Katalog jasa dan suku cadang (`kode_item` unik, `tipe`, `harga_satuan`, `stok`) |
| `detail_servis` | Tabel | Tabel relasi/junction transaksi & item (`uq_detail_servis_item`, `qty`, `subtotal`) |
| `vw_item_terlaris` | View | Rekap `kode_item`, `nama_item`, `tipe`, `total_terjual`, dan `total_nilai` |

## Cara Import Database

1. Buka terminal / CLI MariaDB (XAMPP) dan masuk sebagai `root`:
   ```bash
   mysql -u root
2. Buat dan aktifkan database:
   ``` bash
   CREATE DATABASE IF NOT EXISTS db_uas_202512027;
   USE db_uas_202512027;
3. Import file dump:
   ``` bash
   SOURCE /path/ke/db_uas_202512027.sql;
4. Link Youtube:
   ``` bash
   https://youtu.be/o3VEtGliHDI?si=Ac9_Ns8R35fQoKum
