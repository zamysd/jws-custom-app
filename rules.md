# Rules

- Flutter null safety.
- Networking never inside widgets.
- UDP transport isolated in service layer.
- No hardcoded fake command payloads.
- Every unconfirmed protocol field must be marked TODO/UNCONFIRMED.
- Validate HEX and ports before send.
- Log every TX/RX packet with timestamp.
- Do not retry indefinitely.
- Keep protocol implementation replaceable.
