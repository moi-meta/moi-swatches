# Swatches

Build a color picker with keyboard focus, hex accessibility labels and custom painting. Supports Windows x64 and Android arm64-v8a and x86_64.

```sh
moi add swatches@2.0.0
```

```scheme
(import (swatches))

(def shades (ramp 168))
(hex-color (car shades))
(swatch-button 'mint (car shades) #t '(pick 0))
```

`ramp` returns five packed RGB colors. Each button measures 48 by 64 logical units. Use a unique key and supply the event for your reducer. See [Palette](https://github.com/moi-meta/moi/tree/main/examples/palette) for a complete application.

## Upgrading from 1.0.0

Version 2 uses the painting and interaction helpers in `(moi container)` and requires moi 0.35.0 through 0.x. It depends on [Spectrum 1.0.1](https://github.com/moi-meta/spectrum). The registry installs it automatically. If your app also pins Spectrum directly, update both together with `moi update` and review the changed pins. The three exported functions keep their signatures.

Run `moi publish . --output out` to validate and package the source locally. See [LICENSE](LICENSE) for terms.
