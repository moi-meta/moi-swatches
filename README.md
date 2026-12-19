# moi-swatches

Build a color picker with keyboard focus, hex accessibility labels and custom painting.

**[4.0.1](https://github.com/moi-meta/moi-swatches/releases/tag/v4.0.1)** · [moi SDK](https://github.com/moi-meta/moi#installation) 0.71.0 or later in the 0.x series

**Targets** Windows x64, Linux x64, macOS ARM64 and x64, Android ARM64 and x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed. For an older SDK, keep the [previous release](https://github.com/moi-meta/moi-swatches/releases/tag/v4.0.0).

## Use in a project

Run from the directory containing `moi.json`.

```sh
moi add moi-swatches@4.0.1
```

```scheme
(import moi-swatches:swatches)

(def shades (swatches/ramp 168))
(swatches/hex-color (car shades))
(swatches/swatch-button 'mint (car shades) #t '(pick 0))
```

`swatches/ramp` returns five packed RGB colors. Keep the chosen index in your model and pass a true selected flag only for the current shade. Each button measures 48 by 64 logical units. Use a unique key and supply the event for your reducer. See [Palette](https://github.com/moi-meta/moi/tree/main/examples/palette) for a complete application.

## Upgrading

Version 3 renames the package and library from `swatches` to `moi-swatches`. All three functions keep their signatures. The registry installs [moi-spectrum 2.1.1](https://github.com/moi-meta/moi-spectrum) automatically. Use your earlier SDK to remove the old package with `moi remove swatches`, update your import and add the new package. Version 4 uses the current `moi/view` library and originally required moi 0.38.0. The button and color APIs are unchanged.

Run `moi publish . --output out` to validate and package the source locally. See [LICENSE](LICENSE) for terms.

## Release probe

From a [moi 0.62.0 or later](https://github.com/moi-meta/moi/blob/main/docs/testing.md#testing-an-app) checkout, run `moi test --suite package-probe --source ../moi-swatches`. This builds a temporary release from the local package and runs [the probe](tests/probe/main.moi) with the SDK’s expectations.
