# Build notes

## Application

`src/TwoButtons.dpr` is a small native Windows GUI program. It creates two Windows buttons:

- **Tombol 1** displays `Halo dari Delphi!`.
- **Tombol 2** displays `GitHub Actions berhasil menguji aplikasi Delphi!`.

The program uses the Windows API directly, avoiding a dependency on VCL or Lazarus/LCL for this small experiment.

## Free Pascal compatibility build

The GitHub-hosted Windows workflow installs Free Pascal and compiles the same Object Pascal source for Win32. This checks source compatibility and produces a downloadable Windows executable, but **it is not a Delphi compiler build**.

## Actual Embarcadero Delphi build

GitHub-hosted runners do not include RAD Studio/Delphi. The optional `delphi-build` job requires a self-hosted Windows runner with a properly licensed Delphi installation and the runner labels `self-hosted`, `Windows`, and `delphi`.

Set repository variable `DELPHI_RUNNER_ENABLED` to `true` only after that runner is configured. The job uses the installed `dcc32.exe` compiler. Do not upload or share Delphi installation files or license credentials in this repository.

Delphi Community Edition licensing has restrictions on moving its compiler to another machine/build server; verify the applicable license before configuring a self-hosted or remote build runner.
