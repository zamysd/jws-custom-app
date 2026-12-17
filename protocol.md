# Protocol

## Confirmed / observed
| Field | Value | Confidence |
|---|---:|---|
| Transport | UDP | High |
| Device IP | 192.168.4.1 | High |
| Destination port | 7500 | High |
| Observed source port | 7700 | High |
| HTTP port 80 | refused | High |
| TCP ports 1-65535 | no open ports observed | High |

## Packet payload
UNCONFIRMED.

A prior capture summary showed a 44-byte UDP send, but raw payload bytes were not available in the CSV summary.

## Required next step
Capture raw PCAP/PCAPNG while performing exactly one action in NewSmartJws, then compare payloads for controlled changes such as `AAAA` vs `AAAB`.

## Future encoder
`JwsCommand -> JwsProtocolEncoder -> Uint8List -> UdpJwsService`

## Safety principle
Never treat guessed bytes as production commands.
