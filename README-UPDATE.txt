HOW TO APPLY THIS ZIP TO Tabish8065/Trip-to-thailand:
1. Extract this zip directly into the root of your local Trip-to-thailand repository (overwrite itineraries/ files when prompted).
2. Run: bash reorganize-assets.sh
   (This moves assets/turkey-day-01..10.jpg -> assets/turkey/day-01..10.jpg and creates assets/<itinerary>/ folders for all 7 trips.)
3. Drop your day images / backdrop.jpg into each assets/<itinerary>/ folder.
4. Commit and push:
   git add -A && git commit -m "Update all itineraries for 2 travelers (LKO+HYD, scooty) + Nepal & Bali + organized assets" && git push
