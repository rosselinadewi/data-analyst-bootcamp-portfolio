# Data Analyst Bootcamp (Batch 8): Perfume Retail Sales Analysis

**[Bahasa Indonesia](#bahasa-indonesia) | [English](#english)**

---

## Bahasa Indonesia

Proyek dari **Bootcamp Data Analyst Batch 8** yang diselenggarakan Karirnex (2-12 November 2026; 12 jam pembelajaran dan 3 jam mini project). Proyek ini mencakup alur kerja analitik data secara menyeluruh: pengumpulan, pembersihan, analisis, hingga penyajian data.

### Dataset (Fiktif)

Data penjualan toko parfum **KarirNex** sepanjang 2025: **10.000 order dan 19 kolom**, mencakup 20 merek dan 6 channel penjualan. Status order terdiri dari Selesai (9.170), Retur (436), dan Dibatalkan (394). Tersedia juga katalog produk dengan 100 varian. Dataset mentah tidak disertakan dalam repositori ini.

Catatan data: pembelian melalui **Live Toktok** pada tanggal 25 (hari gajian) memperoleh diskon 10%.

### Struktur Repositori

```
├── excel/
│   └── pivot-table-karirnex-parfum.xlsx
├── sql/
│   └── toko_parfum_bigquery.sql
├── python/
│   ├── tugas_bootcamp_python.ipynb
│   └── sesi_belajar_python.ipynb
└── looker-studio/
    └── dashboard-parfum-looker-studio.pdf
```

### 1. Excel (Pivot Table)

> **Catatan:** berkas [`pivot-table-karirnex-parfum.xlsx`](excel/pivot-table-karirnex-parfum.xlsx) berisi **data fiktif (dummy)** dari bootcamp, bukan data perusahaan sebenarnya.

| Analisis | Hasil |
|---|---|
| Retur, pembatalan, dan Gross Sales | Retur 4,36% dan pembatalan 3,94%. Gross Sales Rp9,17 miliar; potensi pendapatan yang hilang Rp786,7 juta (8,58%) |
| Net Sales dan AOV | Net Sales Rp8,39 miliar dari 9.170 order Selesai; AOV Rp914.472 |
| Net Sales per gender | Pria 50,97%, Wanita 34,53%, Unisex 14,49% |
| Gender dan konsentrasi parfum | Pria × EDT terbesar (26,96%); tiga kombinasi teratas menyumbang 77,66% Net Sales |
| Rekomendasi channel | Memprioritaskan **Offline - Toko Karirnex** (33,85% Net Sales dengan tingkat pembatalan terendah) |

### 2. SQL (BigQuery)

Kumpulan query lengkap tersedia di [`sql/toko_parfum_bigquery.sql`](sql/toko_parfum_bigquery.sql). Temuan utama:

- Dior memiliki transaksi terbanyak (665), disusul Lattafa (603) dan Chanel (396).
- Desember merupakan bulan dengan transaksi terbanyak (1.074 transaksi).
- 91,7% transaksi berstatus Selesai.
- Woody Aromatic adalah jenis wangi terlaris (1.503 transaksi).
- Hanya tiga konsentrasi dengan harga rata-rata di atas Rp500 ribu: Cologne, EDP, dan EDT.

### 3. Python (Google Colab)

- Notebook: `python/tugas_bootcamp_python.ipynb` dan `python/sesi_belajar_python.ipynb`
- Tautan Colab: [Notebook tugas](https://colab.research.google.com/drive/1thMjx0vz0__SANzR9niUG3gtTvpyd5db?usp=sharing) · [Notebook belajar Python](https://colab.research.google.com/drive/1Wyr5aKNm3mAwXqVivlNXDT5Dlu08Lhcg?usp=sharing)

Temuan utama:

- Pemeriksaan kualitas data tidak menemukan *missing value* maupun duplikat.
- Dior memiliki omzet tertinggi (Rp1,11 miliar). Merek lokal (Karirnex Parfums dan HMNS) unggul dalam volume, sedangkan merek premium unggul dalam omzet.
- Analisis tambahan: AOV per merek menunjukkan Chanel Rp2,6 juta per transaksi, jauh di atas HMNS (Rp228 ribu).
- **Rekomendasi:** mempertahankan volume merek lokal sebagai penarik trafik, sambil memperkuat promosi segmen premium untuk meningkatkan profitabilitas.

### 4. Looker Studio

- Dashboard: [Buka dashboard](https://datastudio.google.com/reporting/07f1f64e-96e9-4db3-b77b-5429a2199353)
- Berkas PDF: [`looker-studio/dashboard-parfum-looker-studio.pdf`](looker-studio/dashboard-parfum-looker-studio.pdf)

Temuan utama:

- Pendapatan mencapai Rp8,39 miliar (93,2% dari target Rp9 miliar) dengan AOV Rp914,5 ribu.
- Evaluasi promo **gajian tanggal 25 di Live Toktok**: rata-rata penjualan harian Rp13,05 juta, sekitar **4,5 kali** lipat dibanding hari biasa (Rp2,89 juta). Promo layak dilanjutkan pada 2026 dengan persiapan stok dan jadwal siaran langsung yang memadai.

### Tools

Excel (Pivot Table) · SQL (Google BigQuery) · Python (Google Colab) · Google Looker Studio

---

## English

A project from the **Data Analyst Bootcamp Batch 8** organized by Karirnex (November 2-12, 2026; 12 hours of instruction and a 3-hour mini project). It covers the full analytics workflow: collecting, cleaning, analyzing, and presenting data.

### Dataset (Fictional)

Sales data for the **KarirNex** perfume store throughout 2025: **10,000 orders and 19 columns**, covering 20 brands and 6 sales channels. Order statuses are Completed (9,170), Returned (436), and Cancelled (394). A product catalog of 100 variants is also provided. The raw dataset is not included in this repository.

Data note: purchases through **Live Toktok** on the 25th (payday) receive a 10% discount.

### Repository Structure

```
├── excel/
│   └── pivot-table-karirnex-parfum.xlsx
├── sql/
│   └── toko_parfum_bigquery.sql
├── python/
│   ├── tugas_bootcamp_python.ipynb
│   └── sesi_belajar_python.ipynb
└── looker-studio/
    └── dashboard-parfum-looker-studio.pdf
```

### 1. Excel (Pivot Tables)

> **Note:** the file [`pivot-table-karirnex-parfum.xlsx`](excel/pivot-table-karirnex-parfum.xlsx) contains **fictional (dummy) data** from the bootcamp, not real company data.

| Analysis | Result |
|---|---|
| Returns, cancellations, and Gross Sales | Returns 4.36% and cancellations 3.94%. Gross Sales IDR 9.17 billion; potential lost revenue IDR 786.7 million (8.58%) |
| Net Sales and AOV | Net Sales IDR 8.39 billion from 9,170 completed orders; AOV IDR 914,472 |
| Net Sales by gender | Men 50.97%, Women 34.53%, Unisex 14.49% |
| Gender and fragrance concentration | Men × EDT is the largest (26.96%); the top three combinations account for 77.66% of Net Sales |
| Channel recommendation | Prioritize **Offline - Toko Karirnex** (33.85% of Net Sales with the lowest cancellation rate) |

### 2. SQL (BigQuery)

The full set of queries is in [`sql/toko_parfum_bigquery.sql`](sql/toko_parfum_bigquery.sql). Key findings:

- Dior has the most transactions (665), followed by Lattafa (603) and Chanel (396).
- December is the month with the most transactions (1,074).
- 91.7% of transactions have a Completed status.
- Woody Aromatic is the best-selling fragrance type (1,503 transactions).
- Only three concentrations have an average price above IDR 500,000: Cologne, EDP, and EDT.

### 3. Python (Google Colab)

- Notebooks: `python/tugas_bootcamp_python.ipynb` and `python/sesi_belajar_python.ipynb`
- Colab links: [Assignment notebook](https://colab.research.google.com/drive/1thMjx0vz0__SANzR9niUG3gtTvpyd5db?usp=sharing) · [Python learning notebook](https://colab.research.google.com/drive/1Wyr5aKNm3mAwXqVivlNXDT5Dlu08Lhcg?usp=sharing)

Key findings:

- The data quality check found no missing values or duplicates.
- Dior has the highest revenue (IDR 1.11 billion). Local brands (Karirnex Parfums and HMNS) lead in volume, while premium brands lead in revenue.
- Additional analysis: AOV per brand shows Chanel at IDR 2.6 million per transaction, far above HMNS (IDR 228 thousand).
- **Recommendation:** maintain local-brand volume as a traffic driver while strengthening promotion of the premium segment to improve profitability.

### 4. Looker Studio

- Dashboard: [Open dashboard](https://datastudio.google.com/reporting/07f1f64e-96e9-4db3-b77b-5429a2199353)
- PDF file: [`looker-studio/dashboard-parfum-looker-studio.pdf`](looker-studio/dashboard-parfum-looker-studio.pdf)

Key findings:

- Revenue reached IDR 8.39 billion (93.2% of the IDR 9 billion target) with an AOV of IDR 914.5 thousand.
- Evaluation of the **payday promotion on the 25th via Live Toktok**: average daily sales of IDR 13.05 million, about **4.5 times** the level on regular days (IDR 2.89 million). The promotion is worth continuing in 2026, with adequate stock and live-stream scheduling.

### Tools

Excel (Pivot Tables) · SQL (Google BigQuery) · Python (Google Colab) · Google Looker Studio
