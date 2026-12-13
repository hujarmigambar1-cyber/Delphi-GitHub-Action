# Delphi GitHub Actions

Eksperimen membangun aplikasi desktop Object Pascal melalui GitHub Actions.

## Target eksperimen

- Aplikasi Windows sederhana dengan dua tombol.
- Tombol pertama menampilkan pesan `Halo dari Delphi!`.
- Tombol kedua menampilkan pesan `GitHub Actions berhasil menguji aplikasi Delphi!`.
- Workflow Windows menjalankan proses build dan mengunggah hasilnya sebagai artifact.

## Catatan toolchain

Build hanya akan disebut **Delphi** apabila workflow benar-benar menggunakan compiler Embarcadero Delphi (`dcc32`/`dcc64`). Jika lingkungan CI tidak menyediakan toolchain Delphi yang dapat digunakan secara sah dan non-interaktif, workflow alternatif Free Pascal akan diberi label jelas sebagai Free Pascal—bukan diklaim sebagai kompilasi Delphi.


## Menyiapkan runner GitHub Actions

Workflow menargetkan runner Windows milik sendiri dengan tiga label: `self-hosted`, `windows`, dan `delphi`.

1. Pada halaman repository, buka **Settings → Actions → Runners**.
2. Pilih **New self-hosted runner**, lalu pilih Windows dan arsitektur yang sesuai.
3. Ikuti instruksi GitHub untuk mengunduh dan mengonfigurasi runner pada komputer Windows yang memiliki Delphi berlisensi dan compiler Win32.
4. Saat konfigurasi meminta label tambahan, tambahkan label `delphi`.
5. Jalankan runner dan biarkan tetap aktif saat workflow berlangsung.

Pastikan akun/lisensi Delphi mengizinkan penggunaan compiler pada mesin runner tersebut. Jangan mengunggah file lisensi, kredensial, atau installer Delphi ke repository.

Jika runner belum terdaftar atau sedang offline, job akan berstatus **Queued** dan belum melakukan kompilasi.
