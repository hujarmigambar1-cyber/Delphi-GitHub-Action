# Buttonku — RAD Studio Delphi VCL

Repository ini berisi proyek VCL asli dari RAD Studio Delphi, bukan proyek Free Pascal.

## Source project

- `Buttonku.dpr` — project entry point.
- `Buttonku.dproj` — konfigurasi proyek RAD Studio.
- `unitUtama.pas` — kode form dan event handler.
- `unitUtama.dfm` — desain form VCL.
- `Buttonku.res` — resource proyek.

Aplikasi memiliki dua tombol:
- **Selamat Datang** — menampilkan pesan.
- **Keluar** — menutup aplikasi.

## Build dengan Delphi

Workflow `.github/workflows/delphi-build.yml` menjalankan compiler Embarcadero Delphi `dcc32.exe` pada Windows self-hosted runner dan mengunggah `Buttonku.exe` sebagai artifact.

### Menyiapkan runner

1. Buka repository **Settings → Actions → Runners**.
2. Pilih **New self-hosted runner**, lalu Windows.
3. Ikuti instruksi GitHub pada komputer Windows yang sudah terpasang RAD Studio Delphi dan compiler Win32.
4. Tambahkan label tambahan `delphi`.
5. Pastikan runner aktif saat workflow dijalankan.

Build belum dapat berjalan di GitHub-hosted runner standar karena runner tersebut tidak menyediakan instalasi RAD Studio Delphi. Jangan unggah installer, file lisensi, atau kredensial Delphi ke repository.

Jika runner belum terdaftar atau sedang offline, job akan menunggu dalam status **Queued**.
