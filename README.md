# Delphi GitHub Actions

Eksperimen membangun aplikasi desktop Object Pascal melalui GitHub Actions.

## Target eksperimen

- Aplikasi Windows sederhana dengan dua tombol.
- Tombol pertama menampilkan pesan `Halo dari Delphi!`.
- Tombol kedua menampilkan pesan `GitHub Actions berhasil menguji aplikasi Delphi!`.
- Workflow Windows menjalankan proses build dan mengunggah hasilnya sebagai artifact.

## Catatan toolchain

Build hanya akan disebut **Delphi** apabila workflow benar-benar menggunakan compiler Embarcadero Delphi (`dcc32`/`dcc64`). Jika lingkungan CI tidak menyediakan toolchain Delphi yang dapat digunakan secara sah dan non-interaktif, workflow alternatif Free Pascal akan diberi label jelas sebagai Free Pascal—bukan diklaim sebagai kompilasi Delphi.
