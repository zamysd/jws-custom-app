# JWS Custom App

Prototype Flutter untuk reverse engineering dan pengujian komunikasi JWS M26.

## Fakta protokol yang sudah diamati
- Target device: `192.168.4.1`
- Transport: UDP
- Destination port: `7500`
- Source/local port yang diamati pada NewSmartJws: `7700`
- TCP `1-65535`: tidak ditemukan port terbuka pada pengujian pengguna

## Penting
Format payload command belum diketahui. Aplikasi ini **tidak mengarang** command edit text/sinkron jam. Gunakan halaman Raw Packet Tester hanya dengan payload yang diperoleh dari capture yang sah pada perangkat milik sendiri.

## Menjalankan
1. Install Flutter stable.
2. Jalankan `flutter pub get`.
3. Hubungkan perangkat Android.
4. Jalankan `flutter run`.
5. Sambungkan HP ke Wi-Fi JWS.
6. Bind listener ke local port `7700`.
7. Masukkan payload HEX yang sudah diketahui.

## Next milestone
- Capture payload asli NewSmartJws.
- Identifikasi header, command, length, payload, checksum.
- Implement `JwsProtocolEncoder`.
- Tambahkan UI Edit Text setelah command benar-benar terkonfirmasi.
