# Changelog

All notable changes to StereoWeave are documented in this file.

## StereoWeave Viewer 0.1.0 — 2026-12-23

The first public build of the Mac app. It shows a scaled copy of one window.

## [0.2.4] — 2026-12-20

- The command checks that your Polar key belongs to StereoWeave before it asks for a device seat. The free commands still work without a key.

## [0.2.3] — 2026-12-20

- Convert full-height and vertically squeezed top-and-bottom photos and movies with `full-tab` and `half-tab` on Apple Silicon. Existing `tab` commands keep their original behavior.
- Check the frame and eye sizes for free with `weave --dry-run`, `convert --dry-run` or `dry_run: true` in either MCP media tool. This fixes an issue where `--dry-run` could still write an output file.
- Keep the two eyes separate when expanding Half SBS. In an 8×4 red and blue PNG test, the unwanted color at both edges dropped from 64 to 0 on a scale of 0–255.
- Try the [two-frame test movie](examples/half-tab.mov) with the [setup guide](README.md#check-a-half-tab-movie-for-3d-glasses) in English, Spanish, Brazilian Portuguese, Arabic and Simplified Chinese.

## [0.2.2] — 2026-12-13

### Changed
- Upgraded `stereoweave mcp` handshake to `protocolVersion: "2025-03-26"` and published enriched tool descriptions (explicit Pro-license and Linux `HARDWARE_UNAVAILABLE` error semantics) alongside `annotations` and per-parameter descriptions/examples.

## [0.2.1] — 2026-12-07

### Added
- Linux x86_64 build, `stereoweave-0.2.1-linux-x86_64.tar.gz`, compiled on Ubuntu 22.04 with Swift 6.4.3 and the Swift runtime linked in. It needs glibc 2.35 or newer and libcurl 4 (`libcurl4` on Debian and Ubuntu). Before release, `--version` and an MCP `initialize` + `tools/list` run from the archive in `debian:bookworm-slim` as user `nobody`.
- On Linux, `probe` lists connected displays from `/sys/class/drm`, with the EDID each connector exposes, and exits `3` when none is connected. `edid inspect`, `edid budget`, `edid patch`, `license` and `mcp` behave as on macOS.

### Not available on Linux
- `weave` and `convert` need Metal and VideoToolbox. On Linux they exit `3` (`HARDWARE_UNAVAILABLE`) before any licence or file check, and the MCP `weave_frame` and `convert_spatial_media` tools return the same error.
- Linux does not read macOS display override files. There `edid apply` and `edid restore` exit `3` unless `--override-dir` names a directory, for example to stage files for a Mac. To load a patched EDID on Linux, write it with `edid patch --out <name>.bin` (Pro) and use the kernel parameter `drm.edid_firmware=`.
- Each of these errors has its own hint naming what does work (an Apple Silicon Mac for `weave` and `convert`; `--override-dir`, or `edid patch --out` with `drm.edid_firmware=`, for overrides) instead of the generic "connect a display or pass --fixture" hint, which cannot help there.

### Changed
- The MCP `convert_spatial_media` tool reports a missing VideoToolbox pipeline before it checks the licence, as `weave_frame` already did. On macOS the pipeline is always present, so replies there do not change.
- EDID fingerprints use a bundled SHA-256 instead of CryptoKit, which Linux does not have. It matches the FIPS 180-4 test vectors and, on macOS, CryptoKit for every input length from 0 to 300 bytes.
- One helper tells JSON and plist booleans from numbers on both platforms (Linux Foundation can return a Swift `Bool` where macOS returns an `NSNumber`). The answers on macOS do not change.
- On Linux the licence activation label sent to Polar.sh is `stereoweave-linux`. On macOS it is still the computer's name.
- `--version --json` and `--describe` report the build's platform (`macos-arm64` or `linux-x86_64`), and the `--describe` summaries of `probe`, `edid apply`, `weave` and `convert` say what each does on Linux.
- The test suite builds and runs on Linux: 55 tests (63 on macOS; the Metal and VideoToolbox suites are macOS-only).

## [0.2.0] — 2026-12-06

Fixes from an independent QA audit. Each change below has a regression test; the 0.1.0 figures in parentheses come from running the 0.1.0 binary.

### Changed (behaviour)
- **`convert` output safety**: `--output` is checked before encoding. An empty path, an existing directory or symlink, a path whose parent does not exist, or the input file itself exits `2` (`INVALID_USAGE`) and nothing is removed (for `--output ""`, 0.1.0 replaced the working directory, contents included, with the video). The finished file is renamed onto `--output` in one same-directory `rename(2)`, replacing only a regular file. The MCP `convert_spatial_media` tool applies the same checks.
- **`convert` interrupts**: `SIGINT`, `SIGTERM` and `SIGHUP` cancel the writer, delete the hidden `.stereoweave-<UUID>.<ext>` temp file, print the `INTERRUPTED` error envelope under `--json`, and exit `130` (0.1.0 died from the signal and left the temp file).
- **`edid apply` staging**: the new override is written to `<target>.pending`, read back, and renamed over the target only after an explicit `y`. A timeout, refusal, unwritable prompt, `SIGINT`/`SIGTERM`/`SIGHUP`/`SIGQUIT`, or `SIGKILL` leaves the previous override (or, on a first-time apply, no override); 0.1.0 wrote the live override before asking and kept it after `SIGHUP`, `SIGQUIT`, `SIGPIPE`, `SIGKILL`, or a prompt it could not write. `SIGPIPE` is ignored process-wide.
- **Snapshot provenance**: the first snapshot is kept until `edid restore` consumes it (a second apply no longer overwrites it), and `snapshot_v<v>_p<p>.json` records the sha256 of the prior and the installed override. `apply` and `restore` refuse (exit `2`) to replace or delete an override that matches neither unless `--force`; `restore` without a snapshot never deletes an override StereoWeave did not install.
- **`edid restore --dry-run`** reports the planned write-back or deletion (`"dryRun": true`) and changes nothing (0.1.0 ignored the flag and deleted the override).
- **Apply identity**: the plist's EDID bytes 8-11 and its `DisplayVendorID` / `DisplayProductID` must match `--display-vendor` / `--display-product`, which now parse as 1-4 hex digits (UInt16); a mismatch exits `2`.
- **Commercial licence**: a cache older than 7 days is revalidated with its stored activation id and `validatedAtUTC` is refreshed; the licence turns inactive only on a non-granted Polar answer or when offline past the 14-day grace. Re-activating the key already active on this Mac revalidates that activation instead of consuming another. A cache entry needs both key and activation id, and timestamps more than 5 minutes in the future are rejected. `STEREOWEAVE_POLAR_ORG_ID` is honoured only in debug and OSS builds. Under `sudo`, the cache and snapshots use the invoking user's home (`SUDO_UID`). All Polar HTTP goes through `LicenseTransportPort`, so tests use a stub instead of the network.
- **MCP**: `tools/call` arguments are validated against each tool's `inputSchema`, now closed with `additionalProperties: false` and `required`. Non-integral or out-of-range numbers (for example `1e300`, which crashed 0.1.0), wrong types and unknown keys return `isError: true` with the `{"ok":false,"code","message","hint"}` envelope instead of a trap or a silent default. JSON-RPC batches are answered as arrays, scalars and empty batches get `-32600`, and response objects are not answered.
- **CVT-RB v2** (`edid budget`, patch timings): vertical back porch 6, vertical sync 8, vertical front porch = VBI - 14, pixel clock rounded down to 1 kHz. 3840x1080@60 is now 261.307 MHz with VFP 17 (0.1.0: 261.310 MHz, VFP 1); 3840x2160@60 is 522.614 MHz with VFP 48 (0.1.0: 522.620 MHz, VFP 1).
- **HDMI 4:2:2**: on HDMI TMDS links YCbCr 4:2:2 is counted at 24 bits per pixel, so 3840x2160@75 8-bit 4:2:2 on `hdmi20` needs 15.79 Gbps and reports `fits: false` (0.1.0: 10.53 Gbps, `fits: true`).
- **`--preset hdmi-3d-framepack`** merges 3D_present and 3D_Structure_ALL into the sink's existing HDMI VSDB, keeping deep-colour flags, Max TMDS, latency, HDMI_VICs, physical address and block order, and raises the CTA-861 revision to 3 when it is lower.
- **`--preset force-rgb444`** clears byte 24 bits 4-3 only on EDID 1.4 digital inputs; EDID 1.3 and analog inputs keep byte 24.
- **CTA-861 parsing**: data blocks are merged across every CTA extension block, the SVD native bit is stripped only for codes 129-192 (VIC 193 and above are kept), and a block with `d=0` yields no detailed timings or data blocks.
- **CLI contract**: a closed or broken stdout exits `1` with a stderr diagnostic instead of aborting; `--help --json` returns the usage as JSON; `edid budget` without `--width`, `--height` and `--hz` exits `2`; `edid patch <f> --out <f>` refuses to overwrite its own input without `--force`; a missing input file exits `2` with a hint that names `--fixture`.
- **`--describe`**: `mcp`, `convert`, `weave`, `edid patch` and `license` are labelled `reversible-write`, `edid apply` and `edid restore` `privileged`; the manifest gains a `side_effects` legend and exit code `130`, and says DisplayID blocks are detected, not decoded.

### Docs
- README, SKILL.md, SECURITY.md, `llms.txt` and the Polar listing say that an override takes effect only after the display reconnects or the Mac reboots and that the confirmation timer does not test the display; the claim that an expiring timer protects a blank screen is removed. No `edid verify` command was added.
- Footprint re-measured: the stripped release binary is 789,312 bytes (0.1.0: 645,216); `--version` cold start is unchanged (10.0 ms vs 10.2 ms median in the same run).

### Tests
- 50 tests (0.1.0: 16), passing in both the commercial and the `-DOSS_EDITION` build. New suites drive the compiled binary over pipes and a pseudo-terminal (signals, closed stdout, MCP over stdio), check VESA CVT 1.2 reference timings, and use QA fixture EDIDs under `Tests/StereoWeaveTests/Fixtures/`.
- Pointed at the 0.1.0 binary, the 9 binary-driving tests all fail (71 assertion failures). The in-process tests use seams 0.1.0 does not have (a stub licence transport, recording override storage, an injected effective uid). The two mutations that survived the QA audit's run of the old suite now fail it: a 300 µs minimum VBI with a 4-line V sync fails the CVT reference-timing test, and installing the staged override when confirmation fails breaks 3 test classes.
- Corrected expectations: the rollback tests used vendor `3a6c` with the XREAL fixture, whose EDID says `3a4c`; the identity check rejects that, so they now use `3a4c`. Two licence-gate tests asserted the commercial gate in the OSS build too and failed there on 0.1.0; they now assert the OSS behaviour under `#if OSS_EDITION` and are unchanged for the commercial build.

## [0.1.0] — 2026-11-20

### Added
- **Hardware Display & EDID Inspector**: Live CoreGraphics + IOKit display prober (`probe`), VESA EDID 1.4 / CTA-861 / HDMI 3D VSDB / DisplayID 2.x binary decoder (`edid inspect`), and 4 built-in spec-compliant hardware fixtures (`xreal-ar-glasses`, `odyssey-3d-lenticular`, `lg-oled-ycbcr420`, `projector-hdmi-3d`).
- **CVT-RB2 Timing & Physical Link-Budget Solver**: Deterministic VESA CVT-RB2 generator and physical bandwidth verification across HDMI 1.4/2.0/2.1, DisplayPort 1.2/1.4/2.1, and USB-C 2-lane/4-lane Alt-Mode with DSC checks (`edid budget`).
- **Surgical EDID Patcher & Safe Rollback Installer**: Checksum-verified Full-SBS (`3840x1080@60Hz`, `120Hz`), RGB 4:4:4 YCbCr-strip, and HDMI 1.4 3D VSDB presets (`edid patch`), plus symlink-safe macOS DisplayOverride staging with pre-change snapshot, timed confirmation watchdog, `SIGINT`/`SIGTERM` automatic rollback (`edid apply`), and free-tier `edid restore`.
- **Apple Silicon Metal GPU Stereo & Lenticular Weaver**: Zero-offline-toolchain runtime MSL compute kernels supporting Full-SBS, Half-SBS (with 2x horizontal unsqueeze), TAB, Row/Column Interlaced, Checkerboard, Slanted Subpixel Lenticular optics, Eric Dubois color-preserving anaglyph, and RGB-D depth-image-based rendering (`weave`).
- **Hardware VideoToolbox MV-HEVC Spatial Video Pipeline**: Zero-FFmpeg bidirectional Apple MV-HEVC Spatial Video <-> 3D stereo video converter with audio pass-through and atomic output swapping (`convert`).
- **AI-Agent & Commercial Packaging**: Dual Human + `--json` CLI contract (`schema_version=1`), `--describe` manifest, stdio JSON-RPC 2.0 MCP server (`mcp`), Polar.sh Pro license activation with 14-day offline grace (`license`), `-DOSS_EDITION` compile switch, `SKILL.md`, `server.json`, Homebrew formula, and checksummed macOS arm64 release packaging (`scripts/package_release.sh`).

### Security & QA Hardening
- Passed independent Adversarial QA audit and 16 automated tests covering Metal pixel oracles, VideoToolbox MV-HEVC round-trip pixel verification, DisplayID-first EDID preservation, full-DBC overflow rejection, signal-interrupted rollback, symlink rejection, strict JSON-RPC 2.0 notification handling, and loopback HTTP Polar.sh licensing.
