# Rekayasa Perangkat Lunak Lintas Platform / Integrasi Sistem

## Deskripsi Project

Repository ini merupakan project mata kuliah Rekayasa Perangkat Lunak Lintas Platform / Integrasi Sistem.

Project ini mengimplementasikan integrasi antara Backend, Web Application, dan Mobile Application menggunakan REST API. Sistem dikembangkan untuk menampilkan data sensor serta menyediakan fitur kontrol lampu yang dapat diakses melalui aplikasi web dan mobile.

## Tujuan Project

1. Menerapkan integrasi sistem menggunakan REST API.
2. Menghubungkan aplikasi frontend dengan backend.
3. Mengimplementasikan aplikasi lintas platform menggunakan React dan Flutter.
4. Menerapkan autentikasi menggunakan JSON Web Token (JWT).
5. Mengintegrasikan fitur monitoring sensor dan kontrol lampu.

## Teknologi yang Digunakan

| Bagian | Teknologi |
|---|---|
| Backend | NestJS, Node.js, TypeScript |
| Web Application | React, Vite, Axios |
| Mobile Application | Flutter, Dart |
| API Communication | REST API |
| Authentication | JWT |
| Version Control | Git dan GitHub |

## Struktur Repository

```text
Rekayasa-Perangkat-Lunak-Lintas-Platform-Integrasi-Sistem/
│
├── modular-system/     # Backend NestJS
│
├── ui-system/          # Frontend Web React
│
├── iot_mobile_app/     # Mobile Application Flutter
│
├── .gitignore
└── README.md
```

## Fitur Project

### 1. Backend (NestJS)
- Menyediakan REST API.
- Mengelola data sensor.
- Menyediakan endpoint kontrol lampu.
- Mengimplementasikan autentikasi JWT.

### 2. Web Application (React)
- Menampilkan informasi data sensor.
- Menampilkan status koneksi.
- Menyediakan fitur kontrol lampu.
- Mengakses data melalui REST API.

### 3. Mobile Application (Flutter)
- Menampilkan data sensor melalui aplikasi mobile.
- Mengakses backend menggunakan REST API.
- Menyediakan fitur kontrol lampu.
- Mendukung integrasi dengan backend.

## Cara Menjalankan Project

### Backend
```bash
cd modular-system
npm install
npm run start:dev
```

### Web Application
```bash
cd ui-system
npm install
npm run dev
```

### Mobile Application
```bash
cd iot_mobile_app
flutter pub get
flutter run
```

**Catatan:** Pastikan backend sudah berjalan dan alamat API pada masing-masing aplikasi sudah disesuaikan dengan lingkungan yang digunakan.

## Pengembang

Project ini dikembangkan sebagai bagian dari kegiatan pembelajaran mata kuliah Rekayasa Perangkat Lunak Lintas Platform / Integrasi Sistem.