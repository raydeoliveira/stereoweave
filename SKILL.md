---
name: stereoweave
description: >-
  Unlocks 3D display modes, AR glasses Full-SBS 3840x1080 timings, RGB 4:4:4 OLED fixes,
  Apple Silicon Metal stereo/lenticular weaving, and bidirectional Apple MV-HEVC Spatial Video
  transcoding via the `stereoweave` CLI and built-in MCP server on macOS; display probing and the
  EDID tools also run on Linux x86_64. Use when diagnosing
  external displays, solving HDMI/DP/USB-C link budgets, patching EDID overrides safely, or
  converting 3D/spatial images and videos.
---

# Skill: StereoWeave (`stereoweave`)

## Install
```bash
brew install raydeoliveira/tap/stereoweave
# Or verify capability manifest directly:
stereoweave --describe
```

## Safe Display & EDID Workflow
1. Always probe first (read-only):
   ```bash
   stereoweave probe --json
   stereoweave edid inspect --fixture xreal-ar-glasses --json
   ```
2. Verify physical link bandwidth before patching:
   ```bash
   stereoweave edid budget --width 3840 --height 1080 --hz 60 --bpc 8 --chroma 444 --link usbc-2lane --json
   ```
3. Dry-run EDID patch before writing files:
   ```bash
   stereoweave edid patch --fixture xreal-ar-glasses --preset full-sbs-1080p --dry-run --json
   ```
4. Dry-run, then apply. The vendor/product IDs must match the plist's EDID (bytes 8-11) or apply exits 2. The override is staged as `<target>.pending` and installed only after `y` + Enter within `--confirm-timeout` seconds; a timeout, refusal or signal discards it. macOS loads an installed override only after the display reconnects or the Mac reboots: the confirmation does not test the display, so never pass `--yes` blindly for an untested physical display.
   ```bash
   stereoweave edid apply override.plist --display-vendor 3a4c --display-product 0574 --dry-run --json
   stereoweave edid apply override.plist --display-vendor 3a4c --display-product 0574 --confirm-timeout 15 --json
   ```
5. Restore the pre-StereoWeave state at any time (always free). Preview with `--dry-run` (`plannedAction` is `write-back`, `delete` or `none`; `removedOverride` and `restoredFromSnapshot` stay `false` because nothing changes); restore refuses (exit 2) to delete or replace an override whose sha256 StereoWeave did not record unless `--force`:
   ```bash
   stereoweave edid restore --display-vendor 3a4c --display-product 0574 --dry-run --json
   stereoweave edid restore --display-vendor 3a4c --display-product 0574 --json
   ```

## Spatial 3D Media & Metal GPU Weaving
On Apple Silicon, [download the test clip](https://raw.githubusercontent.com/raydeoliveira/stereoweave/main/examples/half-tab.mov) and check the output dimensions from its folder.

```sh
stereoweave convert --input half-tab.mov --in-layout half-tab --out-layout full-sbs --output glasses.mov --dry-run --json
```

Expect `dryRun=true`, `outputWidth=3840` and `outputHeight=1080`. No file is written. Ask which layout the input uses if it is unclear. A 1920×1080 movie can contain Half SBS or Half TAB. Use `full-tab` for two full-height views and `half-tab` for vertically squeezed views. The older `tab` option reads Full TAB and writes Half TAB.

Both `weave_frame` and `convert_spatial_media` accept `dry_run: true` for free geometry checks. Rendering a movie requires Pro. The preview does not check playback on a physical display.

- Convert Apple MV-HEVC Spatial Video to Full SBS for glasses:
  ```bash
  stereoweave convert --input spatial.mov --in-layout mv-hevc --out-layout full-sbs --output glasses_sbs.mov --json
  ```
- Weave stereo pair or RGB-D depth frame into lenticular, interlaced, SBS, TAB, or Dubois anaglyph:
  ```bash
  stereoweave weave --input frame_sbs.png --in-layout full-sbs --out-layout lenticular --lens-pitch 4.5 --lens-slant 0.3333 --output woven.png --json
  ```

## Native MCP Mode
Run `stereoweave mcp` over stdio (JSON-RPC 2.0, batches supported) to call `probe_displays`, `inspect_edid`, `solve_link_budget`, `patch_edid`, `weave_frame`, and `convert_spatial_media`. Arguments are checked against each tool's `inputSchema` (`additionalProperties: false`): unknown, missing, wrongly typed or non-integral values return `isError: true` with a `{"ok":false,"code","message","hint"}` envelope.

## Exit Codes
- `0` ok | `1` runtime error, unconfirmed override (nothing installed), closed stdout | `2` usage/validation/bandwidth, display-identity or provenance mismatch, unsafe output path | `3` hardware unavailable | `4` permission/symlink denied | `5` Pro license required (`stereoweave license activate --key <KEY>`) | `130` interrupted by a signal after cleanup (staged override or partial video removed)
