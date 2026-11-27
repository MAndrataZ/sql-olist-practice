# SQL Olist Practice

Latihan SQL bertahap menggunakan dataset e-commerce Olist (Brasil), dari dasar sampai studi kasus bisnis. Repo ini mencatat proses belajar: query yang saya tulis, kesalahan yang saya temui, dan hal yang saya pelajari dari tiap sesi.

## Tujuan

- Menyegarkan dan memperdalam SQL untuk posisi data analyst / data scientist / AI engineer
- Berlatih pada data relasional yang realistis (multi-tabel, ada NULL dan data kotor)
- Membangun portofolio yang menunjukkan konsistensi belajar lewat riwayat commit

## Tools

- PostgreSQL
- DBeaver Community
- Dataset: [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Struktur Repo

```
sql-olist-practice/
├── README.md
├── data/
│   └── README.md            # cara mengunduh dataset (CSV tidak di-upload)
├── schema/
│   └── 01_create_tables.sql
├── notes/                   # catatan konsep per hari
├── practice/                # query latihan dan ujian
└── analysis/                # studi kasus bisnis (menyusul)
```

## Progres

| Hari | Topik | Status | Catatan |
|------|-------|--------|---------|
| 1 | SELECT, WHERE, ORDER BY, LIMIT, DISTINCT | Selesai | [notes](notes/day-01.md) · [query](practice/parctice_and_exam_day1.sql) |
| 2 | Fungsi agregat, GROUP BY, HAVING | Belum | |
| 3 | JOIN | Belum | |
| 4 | Subquery dan CTE | Belum | |
| 5 | Window function | Belum | |
| 6 | Studi kasus bisnis | Belum | |
| 7 | Optimasi (index, EXPLAIN) | Belum | |

## Cara Menjalankan

1. Install PostgreSQL dan DBeaver
2. Unduh dataset dari Kaggle ke folder lokal (lihat `data/README.md`)
3. Buat database: `CREATE DATABASE olist;`
4. Jalankan `schema/01_create_tables.sql` pada database `olist`
5. Import CSV ke tiap tabel lewat DBeaver (klik kanan tabel > Import Data)
6. Verifikasi: `SELECT COUNT(*) FROM customers;` harus menghasilkan 99441

## Catatan

- Dataset tidak disertakan di repo karena ukurannya besar; unduh langsung dari Kaggle.
- Kode pos disimpan sebagai `VARCHAR`, bukan angka, supaya nol di depan tidak hilang.
