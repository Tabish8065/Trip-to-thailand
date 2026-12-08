# Trip Planner · Vietnam & Thailand (2026)

Interactive static travel planner powered by separate per-trip JSON files in `itineraries/`, designed for **3 travelers sharing one room** (2 from Delhi/Lucknow + 1 from Hyderabad).

## Structure
- `index.html` — Dynamic template that reads `itineraries/manifest.json` and renders each trip's hero, globe-style curved flight map, day-by-day itinerary (2 to 10+ days), budget calculator, comparison table, logistics/FAQ, PDF print view, and checklist.
- `completed-trips.html` — Archive page for completed trips.
- `itineraries/manifest.json` — Ordered list of active itinerary JSON filenames and default trip ID.
- `itineraries/_template.json` — Reusable template for adding new trips.
- `itineraries/vietnam-5d.json` — Vietnam (5 Days: Hanoi → Ha Long → Ninh Binh → Da Nang → Ba Na Hills).
- `itineraries/thailand-phuket-krabi-5d.json` — Thailand (5 Days: Krabi → Phuket).
- `itineraries/thailand-bkk-pattaya-phuket-6d.json` — Thailand (6 Days: Bangkok → Pattaya → Phuket · No Temples).
- `itineraries/thailand-bkk-pattaya-5d.json` — Thailand (5 Days: Bangkok → Pattaya).
- `itineraries/turkey-10d.json` — Turkey (10 Days: Istanbul → Cappadocia → Pamukkale → Antalya, with locally stored and attributed day photos).
- `backdrop.png`, `assets/backdrop-vietnam.jpg`, `assets/backdrop-bangkok.jpg` — Destination hero backdrops.

## Adding a New Itinerary
1. Copy `itineraries/_template.json` to `itineraries/<your-trip>.json`.
2. Fill in your trip metadata, `places`, `map`, `days` (any number of days), `budget`, `logistics`, and `checklist`.
3. Add `"<your-trip>.json"` to `itineraries/manifest.json`.

## Local Preview
Because `index.html` fetches `.json` files via `fetch()`, preview using a local HTTP server (or GitHub Pages):
```bash
python -m http.server 8000
```
Then open `http://localhost:8000`.
