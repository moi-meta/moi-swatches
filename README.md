# moi-swatches

Build a color picker with keyboard focus, hex accessibility labels and custom painting. Supports Windows x64 and Android arm64-v8a and x86_64.

```sh
moi add moi-swatches@3.0.0
```

```scheme
(import moi-swatches:swatches)

(def shades (swatches/ramp 168))
(swatches/hex-color (car shades))
(swatches/swatch-button 'mint (car shades) #t '(pick 0))
```

`ramp` returns five packed RGB colors. Each button measures 48 by 64 logical units. Use a unique key and supply the event for your reducer. See [Palette](https://github.com/moi-meta/moi/tree/main/examples/palette) for a complete application.

## Upgrading

Version 3 renames the package and library from `swatches` to `moi-swatches`. All three functions keep their signatures. The registry installs [moi-spectrum 2.0.0](https://github.com/moi-meta/moi-spectrum) automatically. Remove the old package with `moi remove swatches`, update your import and add the new package. Version 3 supports moi 0.35.0 through 0.x.

Run `moi publish . --output out` to validate and package the source locally. See [LICENSE](LICENSE) for terms.
