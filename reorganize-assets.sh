#!/usr/bin/env bash
set -e
mkdir -p assets/turkey assets/thailand-bkk-pattaya-phuket assets/vietnam assets/thailand-phuket-krabi assets/thailand-bkk-pattaya assets/nepal assets/bali

# Move existing Turkey day images into assets/turkey/
for i in 01 02 03 04 05 06 07 08 09 10; do
  if [ -f "assets/turkey-day-${i}.jpg" ]; then
    git mv "assets/turkey-day-${i}.jpg" "assets/turkey/day-${i}.jpg" 2>/dev/null || mv "assets/turkey-day-${i}.jpg" "assets/turkey/day-${i}.jpg"
  fi
done

# Move existing backdrops into per-itinerary folders
if [ -f "assets/backdrop-bangkok.jpg" ]; then
  git mv "assets/backdrop-bangkok.jpg" "assets/thailand-bkk-pattaya/backdrop.jpg" 2>/dev/null || mv "assets/backdrop-bangkok.jpg" "assets/thailand-bkk-pattaya/backdrop.jpg"
fi
if [ -f "assets/backdrop-vietnam.jpg" ]; then
  git mv "assets/backdrop-vietnam.jpg" "assets/vietnam/backdrop.jpg" 2>/dev/null || mv "assets/backdrop-vietnam.jpg" "assets/vietnam/backdrop.jpg"
fi

# Add .gitkeep in empty itinerary asset folders so you can drop day-01.jpg, backdrop.jpg, etc.
for d in thailand-bkk-pattaya-phuket vietnam thailand-phuket-krabi thailand-bkk-pattaya nepal bali; do
  touch "assets/${d}/.gitkeep"
done

echo "Assets reorganized into per-itinerary folders under assets/!"
