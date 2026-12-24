# StereoWeave

[![raydeoliveira/stereoweave MCP server](https://glama.ai/mcp/servers/raydeoliveira/stereoweave/badges/score.svg)](https://glama.ai/mcp/servers/raydeoliveira/stereoweave)

> **Product Hub:** [raymonddeoliveira.com/software#stereoweave](https://www.raymonddeoliveira.com/software#stereoweave) · **Releases:** [GitHub Releases](https://github.com/raydeoliveira/stereoweave/releases) · **Verified MCP:** [Glama](https://glama.ai/mcp/servers/raydeoliveira/stereoweave) · **Official MCP Registry:** [io.github.raydeoliveira/stereoweave](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.raydeoliveira%2Fstereoweave/versions/latest) · **Skill:** `npx skills add raydeoliveira/stereoweave`

StereoWeave estimates the bandwidth for a display mode and converts 3D photos and movies on Apple Silicon. On Linux x86_64, use the CLI or MCP server to inspect EDIDs and check link bandwidth.

Want to enlarge one window on a Mac? [StereoWeave Viewer](#stereoweave-viewer-mac-app) is a free app for that.

## Check a Half TAB movie for 3D glasses

On an Apple Silicon Mac running macOS 14 or later, [download the two-frame test movie](https://raw.githubusercontent.com/raydeoliveira/stereoweave/main/examples/half-tab.mov) and open Terminal in its folder. The macOS archive includes the same [half-tab.mov](examples/half-tab.mov) in `examples/`.

```sh
brew install raydeoliveira/tap/stereoweave
stereoweave convert --input half-tab.mov --in-layout half-tab --out-layout full-sbs --output glasses.mov --dry-run
```

```text
Dry run. half-tab 1920x1080 -> 1920x1080 per eye -> full-sbs 3840x1080. No file written.
```

The free check reads the frame size. You tell StereoWeave how the two views are packed. A 1920×1080 frame alone cannot tell you which layout to choose.

| Language | Try the command above |
|---|---|
| English | **Check the size for Full SBS glasses.** Leave `--dry-run` in place. The red top view and blue bottom view should give `3840x1080`. No movie is saved. [Try the free USB-C bandwidth example.](https://raydeoliveira.github.io/scoop-hardware/try.html#en) |
| Español | **Comprueba el tamaño para gafas 3D con Full SBS.** Descarga `half-tab.mov` y ejecuta el comando con `--dry-run`. Debe aparecer `3840x1080`. No se guarda ningún vídeo. [Prueba gratis el ejemplo de ancho de banda USB-C.](https://raydeoliveira.github.io/scoop-hardware/try.html#es) |
| Português do Brasil | **Confira a resolução para óculos 3D no modo Full SBS.** Baixe `half-tab.mov` e rode o comando com `--dry-run`. O resultado esperado é `3840x1080`. Nenhum vídeo será salvo. [Teste grátis o exemplo de largura de banda USB-C.](https://raydeoliveira.github.io/scoop-hardware/try.html#pt-BR) |
| Français | **Vous utilisez des lunettes 3D en mode Full SBS ?** Téléchargez `half-tab.mov` et lancez la commande avec `--dry-run`. La résolution `3840x1080` doit s’afficher sans créer de fichier vidéo. [Testez gratuitement le débit USB-C sur un exemple.](https://raydeoliveira.github.io/scoop-hardware/try.html#fr) |
| العربية | **هل تستخدم نظارات ثلاثية الأبعاد في وضع Full SBS؟** نزّل `half-tab.mov` وشغّل الأمر مع `--dry-run`. يُفترض أن تظهر الدقّة `3840x1080` من دون حفظ ملف فيديو. [جرّب مثال عرض النطاق الترددي لوصلة USB-C مجانًا.](https://raydeoliveira.github.io/scoop-hardware/try.html#ar) |
| 简体中文 | **检查 3D 眼镜全宽左右格式（Full SBS）的视频分辨率。** 下载 `half-tab.mov`，运行上面的命令并保留 `--dry-run`。应显示 `3840x1080`，不会生成视频文件。 [免费试算 USB-C 带宽。](https://raydeoliveira.github.io/scoop-hardware/try.html#zh-CN) |

To save a movie, [get StereoWeave Pro for $29 once](https://buy.polar.sh/polar_cl_MrcR0NZr2XlxyaOUb0Mb1LfcYkpRB95tdMtpr1Okyyf?utm_source=github&utm_medium=listing&utm_campaign=stereoweave&utm_content=readme&utm_term=en), activate your key and run the command again without `--dry-run`. Pick a new output name to avoid replacing a file. Pro covers up to three personal Macs.

### Match the file to your display

| Each view is 1920×1080 before packing | File dimensions | Layout option |
|---|---|---|
| Side by side, full width | 3840×1080 | `full-sbs` |
| Side by side, squeezed horizontally | 1920×1080 | `half-sbs` |
| Top and bottom, full height | 1920×2160 | `full-tab` |
| Top and bottom, squeezed vertically | 1920×1080 | `half-tab` |

Use `--in-layout` for the file and `--out-layout` for the player or display. The older `tab` option reads full height and writes half height. Expanding a squeezed view restores its proportions. Detail lost when squeezing stays lost.

[XREAL’s One series guide](https://tutorials.xreal.com/docs/glasses/one-series/osd/3d-mode/) lists 3840×1080 for Full SBS and 1920×1080 for Half SBS. For the EH-TW7100 projector, [Epson South Africa](https://www.epson.co.za/projectors/home/entertainment/eh-tw7100-with-hc-lamp-warranty-v11h959040) and [Epson Middle East](https://www.epson-middleeast.com/en/projectors/home/entertainment/eh-tw7100-with-hc-lamp-warranty-v11h959040) list both side-by-side and top-and-bottom input. Check your model’s timing limits before playback.

**What we tested.** On a Mac, the two-frame Half TAB sample converted to 3840×1080 Full SBS. The first decoded frame had red on the left and blue on the right. The check does not test playback, cable bandwidth or a physical display. We have not tested these glasses or projectors.

## Check display bandwidth without hardware

```sh
stereoweave edid inspect --fixture xreal-ar-glasses
stereoweave edid budget --width 3840 --height 1080 --hz 60 --link usbc-4lane
```

The bundled EDID fixture reports 1920×1080 at 60 Hz. The bandwidth calculation for 3840×1080 at 60 Hz uses 6.27 Gbps, or 24.2% of the four-lane USB-C link in this example.

## Release measurements

For v0.2.3, the stripped Apple Silicon binary measured 848,128 bytes. All 70 tests passed on macOS, including the Half TAB movie conversion and checks that a dry run leaves an existing output file untouched.

### Previous release measurements

These measurements cover v0.2.2 on an Apple M4 Max with Swift 6.4.2 and Ubuntu 22.04 with Swift 6.4.3.

| Metric | Measured Value |
|---|---|
| Stripped release binary (`arm64`) | `~793 KiB` |
| Compressed release tarball | `~320 KiB` |
| Linux x86_64 binary / tarball | `~59 MB` / `~22.7 MB` |
| External dependencies | `0` on macOS (Apple system frameworks only; no FFmpeg, no Python); glibc 2.35+ and libcurl 4 on Linux |
| Automated test suite | `63` tests on macOS (Metal, VideoToolbox, PTY confirmation, and signal E2E); `55` run on Linux |

## StereoWeave Viewer (Mac app)

StereoWeave Viewer shows an enlarged live copy of one window, such as a small video player. Pick a window, choose how to scale it and go full screen. You can compare Apple's MetalFX scaling with sharpening and plain linear scaling. The app is free. It shows a flat picture, records nothing and can't pass clicks to the original window.

[Download StereoWeave Viewer 0.1.0](https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/StereoWeaveViewer-0.1.0-macos-arm64.zip) (0.2 MB). It needs an Apple Silicon Mac with macOS 14 or later. The interface comes in English, Spanish, Brazilian Portuguese, French, Japanese, Simplified Chinese and Arabic. It opens with a sample picture, so you can try the scaling before you share a window. We've tested the scaling with generated images, not with a live window.

Homebrew users can run `brew install --cask raydeoliveira/tap/stereoweave-viewer` instead.

macOS blocks the first launch because the app is not notarized by Apple. If you downloaded the ZIP, check it before you extract it. The result should be `dbe8fff0a8addfdec7d9437b81af4f7b516d9dd59505d907ad2e33a10d41dfd4`.

```sh
shasum -a 256 StereoWeaveViewer-0.1.0-macos-arm64.zip
```

Open the app once, then choose **Open Anyway** under **System Settings → Privacy & Security**.

## What It Does / What It Does Not Do

| Capability | Status | Tier |
|---|---|---|
| Live display/EDID probe (`probe`): CoreGraphics + IOKit on macOS, `/sys/class/drm` on Linux | Included | Free |
| VESA EDID 1.4, CTA-861 (data blocks merged across every extension block) and HDMI 3D VSDB decoding; DisplayID extension blocks are detected, not decoded (`edid inspect`) | Included | Free |
| VESA CVT-RB2 timing synthesis & HDMI/DP/USB-C link-budget solver (`edid budget`) | Included | Free |
| Dry-run EDID patch preview & checksum verification (`edid patch --dry-run`) | Included | Free |
| Check image and movie dimensions (`weave --dry-run` or `convert --dry-run` on macOS) | Included | Free |
| Dubois color-preserving Red/Cyan anaglyph Metal preview (`weave --out-layout dubois-anaglyph`; macOS) | Included | Free |
| Override restore with a `--dry-run` plan; never deletes an override StereoWeave did not install unless `--force` (`edid restore`) | Included | Free |
| Stdio MCP server: `probe_displays`, `inspect_edid`, `solve_link_budget`, dry-run `patch_edid`, and `weave_frame` for anaglyph output, plus `dry_run` on both media tools | Included | Free |
| Surgical EDID binary + macOS DisplayOverride plist export (`full-sbs-1080p`, `full-sbs-1080p-120`, `force-rgb444`, `hdmi-3d-framepack`) | Included | Pro ($29) |
| Staged override installer: identity and provenance checks, snapshot, confirmation prompt, signal-safe discard (`edid apply`; macOS) | Included | Pro ($29) |
| Full Metal GPU weaver (Full-SBS, Half-SBS unsqueeze, Full and Half TAB, Row/Col Interlaced, Checkerboard, Slanted Subpixel Lenticular, RGB-D DIBR; macOS) | Included | Pro ($29) |
| Bidirectional hardware VideoToolbox MV-HEVC Spatial Video <-> 3D stereo video transcoding with audio pass-through (`convert`; macOS) | Included | Pro ($29) |

**Explicit Non-Goals & Current Verification Limits:**
- **Release binaries for macOS Apple Silicon (`arm64`, macOS 14+) and Linux x86_64 (glibc 2.35+); no Windows build.** On Linux, `weave` and `convert` exit `3` (no Metal or VideoToolbox), and so do the MCP `weave_frame` and `convert_spatial_media` tools. Linux does not read macOS override files, so there `edid apply` and `edid restore` exit `3` unless `--override-dir` names a directory. To load a patched EDID on Linux, write it with `edid patch --out <name>.bin` (Pro) and use the kernel parameter `drm.edid_firmware=<connector>:edid/<name>.bin`.
- **No kernel extensions, SIP disabling, or game-engine DLL injection.** Display overrides use Apple's standard `/Library/Displays/Contents/Resources/Overrides` plist path (requires `sudo` when targeting the system directory). macOS reads an override only when the display reconnects or the Mac reboots.
- **No `edid verify`.** StereoWeave cannot tell whether macOS accepted an override or whether the display shows a picture with it; it only checks the file it wrote.
- **Hardware testing disclosure:** the 63 automated tests for v0.2.2 ran on an Apple M4 Max Mac: read-only CoreGraphics/IOKit probing of the attached display, Metal GPU pixel oracles across all 8 layouts + RGB-D DIBR, VideoToolbox MV-HEVC <-> Full-SBS round trips, pseudo-terminal confirmation and signal tests against the compiled binary, and Polar.sh licensing against a loopback HTTP server and a stubbed transport. Every override test writes into a temporary directory; no override was installed for a real display. Physical AR glasses (XREAL/VITURE/Rokid), lenticular monitors (Samsung Odyssey 3D / Acer SpatialLabs), and 3D projectors have **not** been tested: EDID transformations are verified against VESA EDID 1.4 / CTA-861 binary fixtures, VESA CVT 1.2 reference timings, and strict checksum re-parsing. On Linux, 55 of the tests ran in GitHub Actions on Ubuntu 22.04 (the Metal and VideoToolbox suites are macOS-only). There `probe` was tested against fixture `/sys/class/drm` trees, not a physical display, and `--version` plus an MCP session ran from the release archive in `debian:bookworm-slim` as user `nobody`.

## Install & Uninstall

The Homebrew package installs the macOS build on Apple Silicon with macOS Sonoma (14) or later, and the Linux build on x86_64 Linux with glibc 2.35 or later.

```sh
brew install raydeoliveira/tap/stereoweave
stereoweave edid inspect --fixture xreal-ar-glasses
```

The release page provides the macOS and Linux archives, the MCP bundle and SHA-256 checksums. [Version 0.2.4 downloads](https://github.com/raydeoliveira/stereoweave/releases/tag/v0.2.4)

### macOS Release Tarball

The Apple Silicon binary has an ad hoc signature. It has no Developer ID signature or Apple notarization.
```bash
shasum -a 256 --ignore-missing -c SHA256SUMS.txt
tar -xzf stereoweave-0.2.4-macos-arm64.tar.gz
install -m 755 stereoweave-0.2.4-macos-arm64/stereoweave /usr/local/bin/stereoweave
stereoweave --version
```

### Linux (x86_64)

The Linux build needs glibc 2.35 or later (Ubuntu 22.04+, Debian 12+) and libcurl 4. `probe` reads `/sys/class/drm`; `edid inspect`, `edid budget`, `edid patch`, `license` and `mcp` work as on macOS; `weave` and `convert` exit `3`.

```sh
sudo apt-get install -y libcurl4   # Debian and Ubuntu
curl -fLO https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/stereoweave-0.2.4-linux-x86_64.tar.gz
curl -fLO https://github.com/raydeoliveira/stereoweave/releases/download/v0.2.4/SHA256SUMS.txt
sha256sum --ignore-missing -c SHA256SUMS.txt
tar -xzf stereoweave-0.2.4-linux-x86_64.tar.gz
sudo install -m 0755 stereoweave-0.2.4-linux-x86_64/stereoweave /usr/local/bin/stereoweave
stereoweave probe --json
```

To run the MCP server in a container, build the repository's [Dockerfile](https://github.com/raydeoliveira/stereoweave/blob/main/Dockerfile) with `docker build --platform linux/amd64 -t stereoweave .` and start it with `docker run -i --rm stereoweave`. It runs `stereoweave mcp` as user `nobody` in `debian:bookworm-slim`.

### Uninstall
```bash
# If you installed a system display override, restore it first (and reconnect the display):
sudo stereoweave edid restore --display-vendor <hex> --display-product <hex>
brew uninstall stereoweave        # if installed with Homebrew
rm -f /usr/local/bin/stereoweave  # if installed from a tarball
rm -rf ~/.config/stereoweave
```

## Quick Start

### 1. Probe Connected Displays & Audit an EDID
```bash
stereoweave probe
```
Real output on Apple Silicon MacBook Pro:
```text
Display #1: Built-in Apple Display [0610:a05c] 3024x1964@120.0Hz builtIn=true edid=apple-internal-attributes
```

Inspect a binary EDID file (or one of 4 built-in hardware fixtures: `xreal-ar-glasses`, `odyssey-3d-lenticular`, `lg-oled-ycbcr420`, `projector-hdmi-3d`):
```bash
stereoweave edid inspect --fixture xreal-ar-glasses
```
Real output:
```text
Display: XREAL Air/One (NRL 3a4c:0574) EDID 1.4 [256B, checksums=true]
  Timing (base-dtd-0): 1920x1080@60.0Hz (133320 kHz)
  [!] No HDMI VSDB 3D structures advertised (fix for 3D projectors/TVs: `--preset hdmi-3d-framepack`).
  [!] No Full-SBS 3840x1080 timing advertised (fix for AR glasses / 3D displays: `--preset full-sbs-1080p`).
```

### 2. Verify Physical Cable Link Budget Before Patching
```bash
stereoweave edid budget --width 3840 --height 1080 --hz 60 --link usbc-4lane
```
Real output:
```text
Timing: 3840x1080@60.0Hz (261307 kHz) | PASS: 6.27 Gbps fits within usbc-4lane ceiling (25.92 Gbps, 24.2% load).
```
Timings follow VESA CVT 1.2 Reduced Blanking v2 (H blank 80, V sync 8, V back porch 6, pixel clock rounded down to 1 kHz). On HDMI TMDS links (`hdmi14`, `hdmi20`) YCbCr 4:2:2 is counted at 24 bits per pixel, as HDMI carries it.

Check an impossible link in machine-readable `--json` mode:
```bash
stereoweave edid budget --width 3840 --height 1080 --hz 120 --bpc 10 --link hdmi20 --json
```
Real output:
```json
{"data":{"bitsPerComponent":10,"chroma":"444","dscEnabled":false,"effectiveRequiredGbps":16.144,"fits":false,"link":"hdmi20","linkCapacityGbps":14.4,"recommendation":"FAIL: 16.14 Gbps exceeds hdmi20 ceiling (14.40 Gbps). Lower Hz, use 8bpc, or switch to a 4-lane/FRL6 cable.","requiredGbps":16.144,"timing":{"hBlank":80,"hFrontPorch":8,"hSyncWidth":32,"height":1080,"interlaced":false,"pixelClockKHz":538137,"refreshHz":120,"source":"cvt-rb2","vBlank":64,"vFrontPorch":50,"vSyncWidth":8,"width":3840},"utilizationPercent":112.1},"ok":true,"schema_version":1}
```

### 3. Dry-Run Patch, Metal Weave, MV-HEVC Convert & AI Agent MCP

With StereoWeave installed, add the [agent instructions](SKILL.md) to your project for EDID inspection and spatial video conversion.

```sh
npx skills add raydeoliveira/stereoweave
```

```bash
# Preview Full-SBS 3840x1080@60Hz EDID patch with checksum verification (Free):
stereoweave edid patch --fixture xreal-ar-glasses --preset full-sbs-1080p --dry-run --json

# Activate Pro license via Polar.sh (one activation per Mac, 14-day offline grace, no telemetry):
stereoweave license activate --key <YOUR_POLAR_KEY>

# Weave stereo image pair into slanted subpixel lenticular output on Metal GPU (Pro):
stereoweave weave --input left.png --right right.png --in-layout pair --out-layout lenticular --lens-pitch 4.5 --lens-slant 0.3333 --output woven.png

# Convert Apple Vision Pro / iPhone MV-HEVC Spatial Video -> Full-SBS for AR glasses (Pro):
stereoweave convert --input spatial.mov --in-layout mv-hevc --out-layout full-sbs --output glasses_sbs.mov

# Start stdio JSON-RPC 2.0 MCP server for Claude Code, Codex, Cursor, or Antigravity:
stereoweave mcp
```

`convert` checks `--output` before it encodes anything: an empty path, a directory or symbolic link, a path whose parent does not exist, or the input file itself (the same path, or the same device and inode under another name such as a hard link) exits `2` and nothing is touched. It encodes into a hidden `.stereoweave-<UUID>.<ext>` file beside the output and renames it onto `--output` when done, replacing an existing regular file in one step. `SIGINT`, `SIGTERM` or `SIGHUP` cancels the encode, deletes the hidden file, and exits `130`.

## Safety & Rollback

**What an override does, and when:** `edid apply` installs one file, `<override-dir>/DisplayVendorID-<vendor>/DisplayProductID-<product>`. macOS reads it only when the display reconnects or the Mac reboots, so installing it changes nothing on screen, and the confirmation prompt does not test the display. If the display misbehaves after the reconnect, run `stereoweave edid restore` (from another display or over SSH) and reconnect again.

`edid apply` runs these checks and steps, in order:
1. **Validate**: parses the plist and its `IODisplayEDID` bytes, verifies every 128-byte VESA checksum, and requires EDID bytes 8-11 and the plist's `DisplayVendorID` / `DisplayProductID` to match `--display-vendor` / `--display-product` (1-4 hex digits each). A mismatch exits `2`. Symbolic links are refused (`lstat`).
2. **Provenance**: StereoWeave records the sha256 of the override it installed and of the file it replaced (`snapshot_v<vendor>_p<product>.json` beside the snapshot). When the live override matches neither, `apply` and `restore` refuse with exit `2` unless `--force`.
3. **Dry run**: `--dry-run` (on `apply` and `restore`) reports the plan and writes nothing. In `restore --json` output, `plannedAction` names the plan (`write-back`, `delete` or `none`), while `restoredFromSnapshot` and `removedOverride` report what happened, so both stay `false` on a dry run.
4. **Non-TTY guard**: without a terminal on stdin, `apply` refuses unless `--yes` is supplied.
5. **Staged install**: the new override is written to `<target>.pending` and read back byte-for-byte. It is renamed over the target only after you type `y` + Enter within `--confirm-timeout` seconds (default `15`). A timeout, any other answer, a prompt that cannot be written, or `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT` deletes the pending file and leaves the installed override as it was (exit `1` for a timeout or refusal, `130` for a signal). With `--yes` there is no prompt, but the signal check still runs right before the rename: a signal caught while staging or writing the snapshot discards the pending file, removes a snapshot that attempt created, and exits `130`. `SIGPIPE` is ignored. A `SIGKILL` can leave only the `.pending` file beside an unchanged override; the next `apply` overwrites it and `restore` deletes it.
6. **Snapshot**: on the first confirmed apply, the override that existed before StereoWeave is copied to `~/.config/stereoweave/snapshots/` (or `--snapshot-dir`). Later applies keep that first snapshot until `edid restore` consumes it. Under `sudo`, `~` is the invoking user's home (from `SUDO_UID`), and every directory and file StereoWeave creates there (snapshot directory, snapshot, provenance record, licence cache, including a missing `~/.config`) is handed back to that user with `lchown`, so later runs without `sudo` can update them. The system override itself stays root's. Tests check the home lookup with an injected effective uid and the hand-back with a stand-in for `lchown` that records each call; the suite never runs as root, so no real `sudo` run has been tested.
7. **Restore**: `stereoweave edid restore --display-vendor <hex> --display-product <hex>` writes the snapshot back, or deletes StereoWeave's override when none existed before. It is free on every tier.

Real output with `--override-dir "$D/Overrides" --snapshot-dir "$D/snaps"` (abbreviated below as `$DIRS`; `$D` is a temporary directory). First a dry run, then a restore over an override that another tool put there:
```text
$ stereoweave edid apply glasses.plist --display-vendor 3a4c --display-product 0574 $DIRS --dry-run
Dry run: plist, EDID checksums, display identity and override provenance verified; would stage DisplayProductID-574.pending and install it only after confirmation. Zero files modified. [$D/Overrides/DisplayVendorID-3a4c/DisplayProductID-574]
$ stereoweave edid restore --display-vendor 3a4c --display-product 0574 $DIRS
error [INVALID_USAGE]: $D/Overrides/DisplayVendorID-3a4c/DisplayProductID-574 was not installed by StereoWeave (no provenance record, no snapshot); refusing to delete it.
hint: Remove it yourself if it is unwanted, or pass --force to delete it.
```

## Exit Codes & CLI Contract

Every command accepts `--json` and emits `{"schema_version":1,"ok":true|false,"data":...,"error":...}` to `stdout` (diagnostics only on `stderr`). Run `stereoweave --describe` for the machine-readable capability manifest (commands, `side_effects` legend, exit codes) or `stereoweave --help [--json]` for full usage. The MCP server validates every `tools/call` against the tool's `inputSchema`: unknown, missing, wrongly typed or non-integral arguments come back as `isError: true` with the same error envelope.

| Exit Code | Meaning |
|---|---|
| `0` | Success (`"ok": true`) |
| `1` | Runtime error, media/GPU failure, an override that was not confirmed (nothing installed), or a closed/broken `stdout` |
| `2` | Invalid CLI usage, invalid EDID/checksum, display-identity or provenance mismatch, unsafe output path, or link bandwidth exceeded on patch |
| `3` | Hardware unavailable: no connected display or Metal GPU; on Linux also `weave`, `convert`, and `edid apply`/`restore` without `--override-dir` |
| `4` | Permission denied, read-only volume, or symbolic link rejected |
| `5` | Pro license required or invalid/expired Polar.sh license key |
| `130` | Interrupted by a signal after cleanup: the `edid apply` confirmation (staged override discarded), `convert` (hidden temp file removed), or `mcp` while `convert_spatial_media` runs (after its reply) |

## License & Support

- Commercial binary distribution: Free Core + $29 one-time Perpetual Pro license via Polar.sh, valid for up to 3 personal Macs, offline-capable with zero telemetry. The licence's Pro grant names Apple Silicon Macs; on Linux it covers the Free Core features. The commercial licence is `COMMERCIAL_LICENSE.md` in the public GitHub repository, where `LICENSE` is the MIT licence for the documentation, manifests, Dockerfile and skill files. Re-running `license activate` with the key already active on a Mac revalidates that activation instead of using another one.
- Security & vulnerability disclosure: [SECURITY.md](SECURITY.md).
- AI Agent integration docs: [SKILL.md](SKILL.md) and [server.json](server.json).
