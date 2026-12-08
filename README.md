# My Trip Planner · International Group Itineraries

Interactive static travel planner powered by separate per-trip JSON files in `itineraries/`, designed for **2 travelers sharing one double/twin room** (**1 from Delhi (`DEL`) + 1 from Hyderabad (`HYD`)**).

## Structure
- `index.html` — Dynamic template reading `itineraries/manifest.json` to render the hero, globe-style curved flight map, day-by-day itinerary (2 to 10+ days), Group (×2) / Per-Person budget calculator, comparison table, logistics/FAQ, PDF print view, checklist, and GitHub suggestions sync.
- `journey.html` — Scroll-driven animated journey mode with interactive checkpoint polaroids, passport stamps, currency flip, and ambient audio.
- `completed-trips.html` — Archive page for completed trips.
- `itineraries/manifest.json` — Ordered list of active itinerary JSON filenames and default trip ID.
- `itineraries/_template.json` — Reusable template for adding new trips.
- `itineraries/thailand-bkk-pattaya-phuket-6d.json` — Thailand (6D/5N: Bangkok → Pattaya → Phuket · No Temples).
- `itineraries/vietnam-5d.json` — Vietnam (5D/4N: Hanoi → Ha Long → Ninh Binh → Da Nang → Ba Na Hills).
- `itineraries/thailand-phuket-krabi-5d.json` — Thailand (5D/4N: Krabi → Phuket).
- `itineraries/thailand-bkk-pattaya-5d.json` — Thailand (5D/4N: Bangkok → Pattaya).
- `itineraries/turkey-10d.json` — Turkey Grand Circuit (10D/9N: Istanbul → Cappadocia → Pamukkale → Antalya).
- `itineraries/nepal-kathmandu-pokhara-6d.json` — Nepal (6D/5N: Kathmandu → Pokhara → Kathmandu).
- `itineraries/bali-indonesia-6d.json` — Bali, Indonesia (6D/5N: Ubud → Nusa Penida → Seminyak).
- `assets/` — Organized per-itinerary imagery (`assets/turkey/day-01..10.jpg`, `assets/vietnam/backdrop.jpg`, `assets/thailand-bkk-pattaya/backdrop.jpg`, `assets/thailand-bkk-pattaya-phuket/backdrop.jpg`, `assets/thailand-phuket-krabi/backdrop.png`, plus `backdrop.png`).

## Adding a New Itinerary
1. Copy `itineraries/_template.json` to `itineraries/<your-trip>.json`.
2. Fill in your trip metadata, `places`, `map`, `days`, `budget`, `logistics`, and `checklist`.
3. Add `"<your-trip>.json"` to `itineraries/manifest.json`.

## Local Preview
Because `index.html` and `journey.html` fetch `.json` files via `fetch()`, preview using a local HTTP server (or GitHub Pages):
```bash
python -m http.server 8000
```
Then open `http://localhost:8000`.
