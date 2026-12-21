# moi-swatches

Use [moi-swatches 5.0.0](https://github.com/moi-meta/moi-swatches/tree/v5.0.0) with [moi 0.85](https://github.com/moi-meta/moi/blob/v0.85.0/docs/sdk-upgrades.md). The catalog also admits 1.0.0-rc.1, 1.0.0-rc.2 and stable 1.0.x. For an older SDK, keep [4.1.0](https://github.com/moi-meta/moi-swatches/tree/v4.1.0) and its original pins.

Build a color picker with keyboard focus, hex accessibility labels and custom painting.

**Targets** Windows x64, Linux x64, macOS ARM64 and x64, Android ARM64 and x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed.

## Use in a project

Run from the directory containing `moi.json`.

```sh
moi add moi-swatches@5.0.0
```

```scheme
(import moi-swatches:swatches)

(def shades (swatches/ramp 168))
(swatches/hex-color (car shades))
(swatches/swatch-button 'mint (car shades) #t '(pick 0))
```

`swatches/ramp` returns five packed RGB colors. Keep the chosen index in your model and pass a true selected flag only for the current shade. Each button measures 48 by 64 logical units. Use a unique key and supply the event for your reducer. See [Palette](https://github.com/moi-meta/moi/tree/main/examples/palette) for a complete application.

## Upgrading

Run `moi update moi-swatches` to install [moi-spectrum 3.0.0](https://github.com/moi-meta/moi-spectrum/releases/tag/v3.0.0) with native ABI 2. The button and color APIs are unchanged.

Run `moi publish . --output out` to validate and package the source locally. See [LICENSE](LICENSE) for terms.

## Release probe

From a [moi 0.85.0 or later](https://github.com/moi-meta/moi/blob/main/docs/testing.md#testing-an-app) checkout, run `moi test --suite package-probe --source ../moi-swatches`. This builds a temporary release from the local package and runs [the probe](tests/probe/main.moi) with the SDK’s expectations.
