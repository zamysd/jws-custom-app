# Build APK Otomatis

Project ini menyertakan GitHub Actions di `.github/workflows/build-apk.yml`.

## Cara paling mudah
1. Buka tab **Actions**.
2. Pilih **Build Android APK**.
3. Tekan **Run workflow**.
4. Setelah build selesai, buka job tersebut lalu download artifact **JWS-Custom-APK**.
5. Di dalam artifact terdapat `app-debug.apk`.

## Catatan
APK ini adalah versi debug untuk pengujian protokol JWS M26. Command JWS sebenarnya belum di-hardcode karena payload asli belum terkonfirmasi.
