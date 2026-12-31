# POS API

Other apps can use an **open POS** through this API: look up products, add a scanned item to the checkout's cart, see that cart and remove a line from it, sell it to a client (paid or as debt), see a client's debt, take a payment or add a debt, create products and add stock. The phone scanner app (`../pos_scanner`, deployed next to the POS at `…/simple_pos/scanner/`; the checkout's "ماسح الهاتف" chip shows its link and a QR code) is the first client.

The POS stays the only app that writes data. Each request runs through the same code as the POS screens, so stock checks, low-stock alerts and offline-first sync all apply. Nothing is hosted: the transport is a Supabase Realtime channel.

Server code: `lib/services/pos_api/` (`pos_api_protocol.dart` wire format, `pos_api_handler.dart` requests, `pos_api_server.dart` channel).

## Requirements

- The POS is running in **online** mode and signed in. Its checkout page must be open for the `cart_*` requests.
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
| `cart_checkout` | `{customer_id, paid_amount, cart_version}` | `{total, paid, cart, customer}` |
| `customer_lookup` | `{code}` | `{found: false}` or `{found: true, customer}` |
| `customer_search` | `{query}` | `{customers}`, at most 20 |
| `customer_add_debt` | `{customer_id, amount}` (> 0) | `{customer}` with the new debt |
| `customer_pay` | `{customer_id, amount}` (> 0, at most the debt) | `{customer}` with the new debt |
| `customer_create` | `{name, phone?, debt?=0, allow_duplicate?=false}` | `{customer}` |
| `customer_debtors` | `{offset?=0}` | `{total_debt, count, customers}`, 50 at a time |
| `customer_history` | `{customer_id, offset?=0}` | `{count, opening_balance, entries}`, 30 at a time |
| `insights` | `{pin, from, to}` (days, `YYYY-MM-DD`) | see "Insights object" |
| `create_product` | `{name, code?, price?, buying_price?, quantity?, min_stock?}` (numbers ≥ 0) | `{product}` |
| `add_stock` | `{code, quantity}` (> 0) | `{product}` with the new quantity |

Notes on each type:
- **`cart_add`** adds the product to the cart of the open checkout page, exactly as if its barcode had been typed there. It checks stock, including what is already in the cart. If the code isn't known locally, the POS syncs once and retries, so a product created a moment ago is found.
- **`cart_get`** returns the checkout's cart (see "Cart object"). A client shows it when the station's `checkout_open` turns true and after reconnecting; after that the pushed `cart` events keep it current.
- **`cart_remove`** removes the whole line `line_id` (a customer changed their mind), exactly like the POS's "حذف" button. A line that is already gone (removed on the POS, or sold) is not an error: `removed` is false and `cart` is the current cart.
- **`cart_checkout`** sells the open checkout's cart to a client. `paid_amount` is what they pay now (the cart total: paid in full; 0: all debt) and the rest is added to their debt. `cart_version` is the `version` of the cart shown to the user: if the cart changed since, or was already sold, the answer is `cart_changed` and nothing is recorded.
- **`customer_*`** requests don't need an open checkout. `customer_search` matches name, phone or number; an empty query returns the newest clients.
- **`customer_add_debt` / `customer_pay`**: use a UUID as the request `id`. It becomes the record's `sync_id`, so a retry with the same id is counted once even if the POS page was reloaded in between. When no answer arrives, retry with the **same** id, never a new one.
- **`customer_create`**: the request `id` (a UUID) becomes the client's `sync_id`, so retry a lost answer with the same id. A name already used in the store answers `already_exists` (find that client with `customer_search`); send `allow_duplicate: true` with a **new** id to create it anyway.
- **`customer_debtors`** lists the clients who owe money, highest debt first. `total_debt` and `count` cover all of them, not only the page.
- **`customer_history`** is a client's account, newest first. Each entry is `{type, date, amount, paid, balance, voided}`: `type` is `purchase`, `payment` or `added_debt`; `date` is UTC (null when unknown); `paid` only for purchases (null when not recorded); `balance` is the debt right after it. `opening_balance` is the debt before the first entry ("رصيد سابق").
- **`insights`** needs the Private Space PIN, which the POS checks. A wrong one answers `wrong_pin`; after 5 wrong ones in a row every request answers `pin_locked` for a minute.
- `cart_add`, `cart_remove` and `cart_checkout` answer `checkout_busy` while the POS is recording a sale; retry a moment later. `cart` is missing from the answers of POS versions older than these requests, which answer `cart_get` with `unknown_type`.
- **`create_product`** refuses a code that already exists in the store (`already_exists`).
- **`add_stock`** is an atomic increment, so it is safe while sales are happening.

### Customer object

```json
{ "id": "<uuid>", "number": 12, "name": "أحمد", "phone": "0550…", "debt": 1500.0,
  "code": "2922395021577" }
```

`id` is the client's `sync_id`, sent as `customer_id`; `number` is the number this POS shows. A client's card is an EAN-13 computed from `sync_id` (`29` + 10 digits + checksum, `lib/services/customers/customer_code.dart`). A scanner recognises the form (`isCustomerCode`), sends `customer_lookup`, and treats the code as a product when `found` is false.

`code` is the barcode of the client's card; it is missing from older POS versions.

### Insights object

`{from, to, totals, previous, products, restock, restock_count, idle, idle_count, idle_money, customers, weekdays, hours}`, with at most 10 lines per list (`ShopInsights.toJson`, `lib/services/reports/shop_insights.dart`):
- `totals` / `previous`: `{revenue, profit, invoices, average_invoice}` of the period, and of the period of the same length just before.
- `products`: `{quantity, revenue, profit}`, each a ranking of `{name, quantity, revenue, profit, missing_cost}`. `missing_cost`: sold without a buying price, so the profit is overstated.
- `restock`: products finished within 14 days, `{name, stock, days_left, suggested}`.
- `idle`: products in stock without a sale, `{name, stock, blocked, last_sold}`; `idle_money` is the total of `blocked`.
- `customers`: `{name, debt, invoices, revenue, profit}`.
- `weekdays`: average sales of one Monday … Sunday (null: no such day in the period). `hours`: sales by hour, 0–23, in the POS's time.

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
| `already_exists` | `create_product` with a code already used, or `customer_create` with a name already used |
| `invalid` | a missing or invalid field (`message` says which) |
| `insufficient_stock` | `cart_add` asks for more than is in stock |
| `checkout_closed` | a cart request while the station's checkout page isn't open |
| `cart_changed` | `cart_checkout` for a cart that changed or was already sold |
| `checkout_busy` | a cart change or `cart_checkout` while the station records a sale; retry |
| `wrong_pin` | `insights` with a wrong PIN |
| `pin_locked` | too many wrong PINs; wait a minute |
| `wrong_store` | `store_id` doesn't match the station's store |
| `unknown_type` | unsupported `type` |
| `needs_internet` | a request other than `ping` / `cart_*` / `customer_*` sent over Bluetooth |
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

Only `ping`, the `cart_*` and the `customer_*` requests are served over Bluetooth. Every other type answers `needs_internet`: stock changes need the internet. The phone waits 7 s for a response, then sends the request again once with the same id.
