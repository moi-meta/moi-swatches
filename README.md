# moi-swatches

Accessible color buttons and five-shade ramps for moi UI.

**7.0.0** for moi 2.0.0-beta.1 · [API reference](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-swatches@7.0.0) · [Registry](https://moi-meta.github.io/moi-registry/?package=moi-swatches@7.0.0) · [For moi 1.1](https://github.com/moi-meta/moi-swatches/tree/v6.0.0)

Build a color picker with keyboard focus, hex accessibility labels and custom painting.

**Targets** Windows x64, Linux x64, macOS ARM64 and x64, Android ARM64 and x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed.

## Use in a project

Run from the directory containing `moi.json`.

```sh
moi add moi-swatches@7.0.0
```

```scheme
(import moi-swatches:swatches)

(def shades (swatches/ramp 168))
(swatches/hex-color (car shades))
(swatches/swatch-button 'mint (car shades) #t '(pick 0))
```

`swatches/ramp` returns five packed RGB colors. Keep the chosen index in your model and pass a true selected flag only for the current shade. Each button measures 48 by 64 logical units. Use a unique key and supply the event for your reducer. See [Palette](https://github.com/moi-meta/moi/tree/main/examples/palette) for a complete application.

## Upgrading

Run `moi update moi-swatches` to install [moi-spectrum 5.0.0](https://github.com/moi-meta/moi-spectrum/releases/tag/v5.0.0) with native ABI 2. The button and color APIs are unchanged.

Run `moi publish . --output out` to validate and package the source locally. See [LICENSE](LICENSE) for terms.

## Release probe

From a [moi 2.0.0-beta.1](https://github.com/moi-meta/moi/blob/v2.0.0-beta.1/docs/testing.md#testing-an-app) checkout, run `moi test --suite package-probe --source ../moi-swatches`. This builds a temporary release from the local package and runs [the probe](tests/probe/main.moi) with the SDK’s expectations.

## Public API

Select a call for its parameters, return value, examples and source. For local help use `moi api list moi-swatches`.

### `moi-swatches`

`(import moi-swatches:swatches)`

| Call | Purpose |
| --- | --- |
| [`(swatches/hex-color rgb)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-swatches@7.0.0/hex-color) | Format a packed RGB color using six uppercase hexadecimal digits. |
| [`(swatches/ramp hue)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-swatches@7.0.0/ramp) | Build five swatches from a hue in degrees. |
| [`(swatches/swatch-button key rgb selected? event)`](https://moi-meta.github.io/moi/v2.0.0-beta.1/#moi-swatches@7.0.0/swatch-button) | Make a selectable color sample with a stable key, RGB value, selection flag and event. |
