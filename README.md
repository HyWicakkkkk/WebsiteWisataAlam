# SiWicak — Sistem Informasi Wisata Istimewa Cari Alam Kalimantan

Proyek Tugas Besar **Desain Web** menggunakan **Vue 3 (Composition API)**, **Tailwind CSS**, dan **Vue Router**.

## 1. Latar Belakang Masalah
Kalimantan Timur memiliki puluhan destinasi ekowisata hutan, danau, air terjun, dan pesisir yang asri, namun informasi mengenai lokasi, jam operasional, harga tiket resmi, fasilitas konservasi, serta kontak pengelola lokal masih tersebar dan belum terstandarisasi. **SiWicak** hadir sebagai platform informasi ekowisata berkelanjutan untuk memudahkan wisatawan merencanakan kunjungan yang ramah lingkungan sekaligus memberdayakan komunitas lokal.

## 2. Pemenuhan Struktur & Komponen Wajib

| Komponen Wajib | Implementasi pada SiWicak |
|---|---|
| **Framework** | Vue 3 (`<script setup>` Composition API) |
| **Styling** | Tailwind CSS v4 (`@tailwindcss/vite`) |
| **Routing (5 Halaman)** | `/` (Home), `/explore` (Jelajahi/Katalog), `/about` (Tentang), `/contact` (Kontak), `/detail/:id` (Detail Wisata Dinamis) |
| **Komponen (9 Komponen)** | `Navbar.vue`, `Footer.vue`, `HeroSection.vue`, `StatsBar.vue`, `DestinationCard.vue`, `FilterBar.vue`, `ValueCard.vue`, `ContactForm.vue`, `VisitModal.vue` |
| **Navigasi** | Navbar kapsul responsif dengan indikator halaman aktif & menu hamburger mobile |
| **Responsif** | Layout responsif di ukuran Mobile, Tablet, dan Desktop |
| **Interaktivitas** | 1. Filter Kategori & Search real-time (`FilterBar.vue`)<br>2. Modal Simulasi Biaya & Rencana Kunjungan (`VisitModal.vue`)<br>3. Form Kontak dengan validasi & notifikasi (`ContactForm.vue`)<br>4. Galeri Foto Interaktif pada halaman Detail (`Detail.vue`) |
| **Asset Visual** | 5 Gambar lokal di `src/assets/images/` (dari mockup asli) + Font Awesome Icons |
| **Layout** | Menggunakan sistem `flex` dan `grid` Tailwind CSS (tanpa `<table>`) |

## 3. Struktur Folder
```text
src/
├─ assets/
│  └─ images/
│     ├─ card-forest.jpg
│     ├─ detail-lake.jpg
│     ├─ detail-side1.jpg
│     ├─ detail-waterfall.jpg
│     └─ hero-forest.jpg
├─ components/
│  ├─ ContactForm.vue
│  ├─ DestinationCard.vue
│  ├─ FilterBar.vue
│  ├─ Footer.vue
│  ├─ HeroSection.vue
│  ├─ Navbar.vue
│  ├─ StatsBar.vue
│  ├─ ValueCard.vue
│  └─ VisitModal.vue
├─ data/
│  └─ destinations.js
├─ pages/
│  ├─ About.vue
│  ├─ Contact.vue
│  ├─ Detail.vue
│  ├─ Explore.vue
│  └─ Home.vue
├─ router/
│  └─ index.js
├─ styles/
│  └─ main.css
├─ App.vue
└─ main.js
```

## 4. Cara Menjalankan Proyek
```bash
npm install
npm run dev
```
