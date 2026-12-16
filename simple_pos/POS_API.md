# POS API

Other apps can use an **open POS** through this API: look up products, add a scanned item to the checkout's cart, see that cart and remove a line from it, create products and add stock. The phone scanner app (`../pos_scanner`, deployed next to the POS at `…/simple_pos/scanner/`; the checkout's "ماسح الهاتف" chip shows its link and a QR code) is the first client.

The POS stays the only app that writes data. Each request runs through the same code as the POS screens, so stock checks, low-stock alerts and offline-first sync all apply. Nothing is hosted: the transport is a Supabase Realtime channel.

Server code: `lib/services/pos_api/` (`pos_api_protocol.dart` wire format, `pos_api_handler.dart` requests, `pos_api_server.dart` channel).

## Requirements

- The POS is running in **online** mode and signed in. Its checkout page must be open for `cart_add`, `cart_get` and `cart_remove`.
- The client signs in to the same Supabase project (`signInWithPassword`). Channels are **private**: the RLS policies at the end of `supabase/schema.sql` let only authenticated users join them. Also turn off "Allow public access" under Realtime settings in the Supabase dashboard.

## Channel

```
topic:   pos-api:<store id>        (1 or 2)
config:  RealtimeChannelConfig(private: true)
```

Every POS station working on that store is on the store's channel.

### Finding a station (presence)

Each POS tracks this presence payload:

```json
{ "role": "pos", "station_id": "<uuid>", "label": "نقطة البيع 3F2A", "store_id": 1, "checkout_open": true }
```

A client should track `{ "role": "scanner" }`, so the POS can show "phone scanner connected". It then picks a station from `presenceState()`; `checkout_open` updates live.

## Requests and responses

**Always send the envelope nested under a `payload` key** (`wrapEnvelope`): broadcast payload `{ "payload": <envelope> }`. supabase_flutter's `sendBroadcastMessage` writes `type: "broadcast"` and `event` into the top-level map, which would overwrite the envelope's own `type`; the POS answers such a flat request with `invalid`.

The client broadcasts event **`request`** with this envelope:

```json
{ "id": "<unique per request, e.g. uuid>", "to": "<station_id>", "store_id": 1,
  "type": "lookup", "payload": { "code": "6130000000017" } }
```

The addressed station broadcasts event **`response`** (wrapped the same way):

```json
{ "id": "<same id>", "ok": true,  "data": { ... } }
{ "id": "<same id>", "ok": false, "error_code": "not_found", "message": "المنتج غير موجود" }
```

- Match responses by `id`. Ignore other ids: every client on the channel sees every response.
- **Retries are safe.** Resending the same `id` returns the first answer without running the request again.
- `message` is Arabic text meant for the user.
- `store_id` is optional. If it is sent and differs from the station's store, the answer is `wrong_store`.
- On receipt, look for the map that has `id`: it is one or two `payload` levels down depending on the transport (see `unwrapEnvelope`).

### Product object

```json
{ "id": 12, "name": "Coca 33cl", "code": "6130000000017", "price": 60.0, "buying_price": 45.0,
  "quantity": 24.0, "min_stock": 6, "is_active": true }
```

### Types

| type | payload | data |
|---|---|---|
| `ping` | none | `{station_id, label, store_id, checkout_open}` |
| `lookup` | `{code}` | `{found: false}` or `{found: true, product}` |
| `cart_add` | `{code, quantity?=1}` (integer ≥ 1) | `{name, price, cart_quantity, cart_total, cart}` |
| `cart_get` | none | `{cart}` |
| `cart_remove` | `{line_id}` | `{removed, cart}` |
| `create_product` | `{name, code?, price?, buying_price?, quantity?, min_stock?}` (numbers ≥ 0) | `{product}` |
| `add_stock` | `{code, quantity}` (> 0) | `{product}` with the new quantity |

Notes on each type:
- **`cart_add`** adds the product to the cart of the open checkout page, exactly as if its barcode had been typed there. It checks stock, including what is already in the cart. If the code isn't known locally, the POS syncs once and retries, so a product created a moment ago is found.
- **`cart_get`** returns the checkout's cart (see "Cart object"). A client shows it when the station's `checkout_open` turns true and after reconnecting; after that the pushed `cart` events keep it current.
- **`cart_remove`** removes the whole line `line_id` (a customer changed their mind), exactly like the POS's "حذف" button. A line that is already gone (removed on the POS, or sold) is not an error: `removed` is false and `cart` is the current cart.
- `cart_add` and `cart_remove` answer `checkout_busy` while the POS is recording a sale; retry a moment later. `cart` is missing from the answers of POS versions older than these requests, which answer `cart_get` with `unknown_type`.
- **`create_product`** refuses a code that already exists in the store (`already_exists`).
- **`add_stock`** is an atomic increment, so it is safe while sales are happening.

### Cart object

```json
{ "version": 1765880000000001, "total": 240.0,
  "lines": [ { "line_id": "L1", "code": "6130000000017", "name": "Coca 33cl", "price": 60.0, "quantity": 4, "total": 240.0 } ] }
```

- `line_id` identifies a line for `cart_remove`; it is only valid for that checkout page (a line typed by name may have an empty `code`).
- `version` grows with every change, and a newly opened checkout starts above the previous one (it starts from the clock, in microseconds). Keep the highest version per station: answers and pushes can arrive out of order.

### Cart push

Whenever its cart changes (any source: keyboard, phone, quantity edit, delete, sale recorded, store switch), the station broadcasts event **`cart`**, wrapped like an envelope, a moment later (changes within 200 ms are sent once):

```json
{ "payload": { "station_id": "<uuid>", "version": 1765880000000002, "total": 0, "lines": [] } }
```

Every client on the store's channel receives it; keep the carts of the station you work with (see `unwrapCartEvent` in `pos_scanner/lib/protocol.dart`). Nothing is pushed when the checkout closes: presence turns `checkout_open` false.

### Error codes

| error_code | meaning |
|---|---|
| `not_found` | no product with that code in the store |
| `already_exists` | `create_product` with a code already used |
| `invalid` | a missing or invalid field (`message` says which) |
| `insufficient_stock` | `cart_add` asks for more than is in stock |
| `checkout_closed` | a cart request while the station's checkout page isn't open |
| `checkout_busy` | `cart_add` / `cart_remove` while the station records a sale; retry |
| `wrong_store` | `store_id` doesn't match the station's store |
| `unknown_type` | unsupported `type` |
| `needs_internet` | a request other than `ping` / `cart_*` sent over Bluetooth |
| `internal` | unexpected failure on the POS |

If no response arrives within ~10 s, assume the station closed or went offline and pick a station again.

## Example (Dart)

```dart
final channel = Supabase.instance.client.channel(
  'pos-api:1',
  opts: const RealtimeChannelConfig(private: true),
);
channel
  ..onBroadcast(event: 'response', callback: (message) {
    final response = unwrapEnvelope(message); // the map with "id"
    // complete the pending request whose id == response['id']
  })
  ..subscribe((status, _) async {
    if (status == RealtimeSubscribeStatus.subscribed) {
      await channel.track({'role': 'scanner'});
    }
  });

await channel.sendBroadcastMessage(event: 'request', payload: {
  'payload': {
    'id': const Uuid().v4(),
    'to': stationId,
    'store_id': 1,
    'type': 'cart_add',
    'payload': {'code': '6130000000017', 'quantity': 1},
  },
});
```

## Bluetooth transport (no internet)

When the shop has no internet, the Android scanner app talks to the POS over Bluetooth Low Energy instead of Realtime. Chrome's Web Bluetooth can only be a *central*, so the **phone is the peripheral** and the **POS connects to it**. The cashier opens "ماسح الهاتف" → "ربط هاتف بالبلوتوث" and picks the phone (`SCAN-xx`) in Chrome's list. That gesture is the pairing, so there is no login. After a POS page reload the cashier must link the phone again: Chrome doesn't give the page its devices back. While the page stays open, the POS reconnects a phone that dropped by itself.

Code: `lib/services/pos_api/ble_framing.dart`, `pos_bluetooth_session.dart` and `pos_bluetooth_hub.dart` on the POS; `pos_scanner/lib/ble_framing.dart` (a copy, keep in step) and `pos_scanner/lib/bluetooth/` on the phone.

### GATT

One service on the phone, `5c1a7e10-3b2d-4f6a-9c8e-2d7f1b0a4e31`, advertised with the phone's name:

| characteristic | UUID | direction |
|---|---|---|
| `to_pos` | `5c1a7e11-3b2d-4f6a-9c8e-2d7f1b0a4e31` | notify: phone → POS (the POS subscribes) |
| `to_phone` | `5c1a7e12-3b2d-4f6a-9c8e-2d7f1b0a4e31` | write with response: POS → phone |

### Framing

Each message is the UTF-8 JSON `{"event": …, "payload": {…}}`, split into chunks of at most `max_chunk` bytes. Each chunk starts with a 2-byte header, `[seq, flags]`:
- `seq` is the message number, 0–255, wrapping;
- `flags` is 1 for the first chunk and 2 for the last (3 when the message fits in one chunk).

The receiver rebuilds whole messages and drops a message missing a chunk; a request lost that way is recovered by the phone's retry. A message is capped at 64 KiB. `max_chunk` is between 20 and 500: the phone's notify length after the MTU exchange, sent to the POS in `hello`. The POS writes 20-byte chunks until the hello arrives.

### Events

| event | direction | payload |
|---|---|---|
| `hello` | phone → POS | `{name, max_chunk}`, when the POS subscribes and when the MTU changes |
| `station` | POS → phone | `{station_id, label, store_id, checkout_open}`: the answer to `hello`, and sent again whenever the checkout opens or closes or the store changes |
| `request` | phone → POS | the request envelope `{id, type, payload}`, without `to` / `store_id` |
| `response` | POS → phone | the response envelope, as over Realtime |
| `cart` | POS → phone | the cart object with `station_id`, as in [Cart push](#cart-push); only the newest pending one is sent |

Only `ping`, `cart_add`, `cart_get` and `cart_remove` are served over Bluetooth. Every other type answers `needs_internet`: stock changes need the internet. The phone waits 7 s for a response, then sends the request again once with the same id.
