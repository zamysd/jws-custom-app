# Architecture

## Goal
Aplikasi Flutter modular untuk mengontrol JWS M26. UI tidak boleh bergantung langsung pada format packet.

## Layers
`Presentation -> Controller/UseCase -> Repository -> JwsProtocolEncoder -> UdpJwsService -> JWS`

## Current transport
- UDP
- Target `192.168.4.1:7500`
- Local/source port observasi `7700`

## Components
- `UdpJwsService`: bind/send/receive datagram.
- `HexCodec`: parse/format raw HEX.
- `JwsDebugPage`: UI eksperimen.
- Future `JwsProtocolEncoder`: encode/decode packet saat struktur payload sudah diketahui.

## Principle
Perubahan protokol tidak boleh memaksa perubahan UI.
