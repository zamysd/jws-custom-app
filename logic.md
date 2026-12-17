# Logic

## Bind
Open app -> Bind UDP 7700 -> listen for responses -> log RX.

## Send raw packet
Input HEX -> validate -> parse bytes -> send UDP to 192.168.4.1:7500 -> log TX -> await RX asynchronously.

## Error handling
- invalid HEX -> reject
- port bind failure -> show snackbar
- send failure -> show snackbar
- no response -> remains visible in log as TX-only event

## Future
Once payload is confirmed: Form input -> domain model -> command -> encoder -> UDP service.
