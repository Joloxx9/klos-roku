# Kłos fork

`fork/apply-brand.sh` rebrands the checkout as Kłos before a build (channel
title, icons, splash, wordmark, the word Silo in strings). `fork/overlay/`
holds the Kłos images. `.github/workflows/klos-roku.yml` builds the channel
zip on every push to main and publishes it as a prerelease for sideloading.
