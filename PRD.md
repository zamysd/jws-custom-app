# PRD

## Product
JWS Custom — mobile controller for JWS M26.

## Problem
NewSmartJws gagal berkomunikasi pada sebagian perangkat walaupun Wi-Fi dan ICMP ke controller berfungsi.

## Confirmed observations
- JWS gateway/controller: 192.168.4.1
- UDP destination port: 7500
- observed local/source port: 7700
- TCP scan: no open ports observed

## MVP
- Bind UDP 7700
- Send raw packet to 192.168.4.1:7500
- Receive response
- TX/RX log
- Input HEX

## Non-goal for MVP
Do not fabricate edit-text/time-sync commands until payload format is captured and confirmed.

## Phase 2
- protocol encoder/decoder
- running text editor
- time sync
- brightness
- iqamah
- prayer schedule
