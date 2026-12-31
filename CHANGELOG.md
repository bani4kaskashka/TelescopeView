# Changelog

All notable changes to TelescopeView are listed here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.3.0]

### Changed
- On a video ← and → skip 5 seconds and ↑ ↓ change the volume; they never open another file while
  it's still going. After its end → goes on as usual, and PgUp / PgDn always turn.
- A video always fills the window, and fits it again when the window changes or goes fullscreen.
  Zooming in or out stops at the size that fits.
- C no longer saves the video frame on screen until it's switched on in Settings, Viewing.
- The ... menu is much shorter: the rest moved into Picture, File and Tools. Chapters is now
  called Folders. Make default is in Settings, Window.
- Settings has seven pages instead of eleven, and fits any window size.

### Removed
- The page number in the corner in fullscreen.

### Fixed
- Opening a file took about 0.3 seconds longer than needed when no window was open, and the
  picture or video only started loading once the window was ready.
- Videos with pixels that aren't square (DVDs, some TV recordings) were shown squeezed.
- The screen could go to sleep during a video, and a slideshow cut videos off.
- The toolbar's zoom slider lay over the buttons in a narrow window.
- Settings and the shortcut list could open on top of each other.

## [1.2.1]

### Fixed
- Copy image (Ctrl+C) pasted into a folder or a chat as "image.png". On Windows the file now
  goes on the clipboard beside the pixels, so those get the real file under its own name; an
  image editor still gets the pixels.

## [1.2.0]

### Added
- Save this frame: C on a video (or the ... menu / a right-click) saves the frame on screen as a
  PNG next to the video, without opening Pick a frame. Nothing before that frame is decoded. A
  video larger than 2560 px plays scaled down, so that one frame is decoded again at full size.
- Same order as the folder's window (Windows): a folder that's open in Explorer is shown in that
  window's order, whatever it's sorted or grouped by, instead of always by name. The order holds
  after the window closes; F5 asks again. Folders that aren't open in a window use "Sort by" as
  before. On by default; picking a sort by hand turns it off, and "Sort by" in the ... menu or
  Settings turns it back on.
- Select text: Shift+T, or the ... menu or a right-click, reads the words in the pictures on
  screen (comic pages and paused video frames too). Drag, click a word or double-click a line,
  then Ctrl+T copies it. On a picture that fits the window, hold the left button for a moment
  and drag. Works offline: Windows' own text recognition, Apple's Vision on a Mac, and the
  ocrs models on Linux (Latin letters only).
- A Microsoft Store package (.msix) is built with the Windows downloads. It isn't on the
  release page: it installs once the Store signs it.

### Changed
- On a video only a narrow strip at each edge turns to the next or previous file, instead of
  the left and right thirds: a click anywhere else pauses it. Pictures and comics keep the thirds.
- Delete asks first for everyone (it was off unless turned on), with "Don't ask again" in the
  box. A playing video pauses while it asks.
- The Windows downloads and the Linux zips carry ffmpeg 9.1 (9.0 before).

### Fixed
- Ctrl+C, Ctrl+Shift+C and Ctrl+V did nothing from the keyboard, only from the menu.
- Deleting a video while it played could fail on Windows, because the file was still open.

## [1.1.0]

### Added
- Save an enlarged copy, 2x or 4x, in the ... menu. Runs on the CPU, nothing to install.

## [1.0.0]

### Added
- Picture editor: the pencil in the top bar, Shift+E or the ... menu opens it along the bottom. Dials
  for light balance, brightness, exposure, contrast, highlights, shadows, saturation, tint,
  temperature, sharpness, definition and straighten. Crop with free, original and fixed ratios,
  rotate, flip, undo and redo, a before/after Compare line to drag, and Reset. Save replaces the file
  and sends the original to the Recycle Bin; Save a copy writes a new one. EXIF and the color profile
  are kept, and anything that would lose your changes asks first.
- Find duplicates: the ... menu scans a folder for exact copies and look-alikes and shows them in
  pairs to keep or delete. Nothing is deleted until you confirm on the last page, and it goes to the
  Recycle Bin.
- Pick a frame: on a video, the ... menu or a right-click splits it into every frame as a grid,
  starting from where the video was. Save any frame at full resolution as PNG or JPEG. It never
  overwrites a file.
- Glide: an optional slide from one image to the next, with adjustable time. Off by default.
- Side arrows: a small triangle on the side the mouse is on, black or white depending on what's
  under it.
- Find duplicates and Pick a frame can each get an optional toolbar button in Settings, Toolbar.

### Changed
- The bottom page bar is a little bigger and shows which image you're hovering sooner.

## [0.1.4]

### Fixed
- If TelescopeView can't start drawing at all, it now shows a message saying why, including when the
  graphics library crashes while starting. Before, the app could just disappear. The message lists
  both errors, and they also go to stderr.

## [0.1.3]

### Fixed
- TelescopeView now opens on a PC without OpenGL 2, like a virtual machine with no graphics driver,
  by switching to its other way of drawing. If neither works, it says so instead of closing silently.

## [0.1.2]

### Fixed
- Windows: TelescopeView now starts on a PC without the Microsoft C++ runtime. Before, it stopped
  with "MSVCP140.dll was not found", and the installer hung waiting on that message.

## [0.1.1]

### Fixed
- Windows: no more blank white window for a moment when TelescopeView reopens maximized.

## [0.1.0]

The first release.

### Viewing
- Background preloading on a pool of decoder threads: the next pictures are ready before you
  ask for them, and the current one stays up until the next is ready, so nothing flickers.
- Fit to window or width, zoom, zoom lock, enlarge small images, actual size.
- Rotate and flip, saved into the file on request (lossless for JPEG).
- Fullscreen, slideshow, info panel with EXIF (camera, lens, exposure, date taken, GPS).
- Thumbnail panel that slides out from any edge, or stays pinned, or floats.
- Animated GIF, APNG and WebP with pause and frame stepping.
- Videos with sound through ffmpeg, which comes with the Windows downloads and the Linux `.zip`.

### Comics, manga and webtoons
- CBZ, CBR, CB7, CBT, EPUB and (Windows) PDF.
- Webtoon strip mode, two-page spreads, right-to-left reading, split wide pages.
- Chapter-to-chapter reading, bookmarks, `.tvmark` bookmark files, go to page.
- Every folder reopens where you left it.

### Formats
- PNG, APNG, JPEG, WebP, GIF, BMP, TIFF, ICO, TGA, QOI, PNM, HDR, EXR, DDS, Farbfeld,
  JPEG XL, SVG and PSD everywhere.
- On Windows, HEIC / HEIF, AVIF, JPEG XR and camera RAW through the installed Windows codecs.

### Downloads
- Windows installers (per user, no admin, with an uninstaller) and portable zips, for x64 and ARM64.
- macOS: one universal app for Apple silicon and Intel, as a `.dmg` and a `.zip`.
- Linux: portable zips with `install.sh` / `uninstall.sh`, and `.deb` packages, for x64 and ARM64.
- `SHA256SUMS.txt` with every release.

### Interface
- Flat, square, minimal look with dark, light and high-contrast themes.
- Interface size from 100 to 200%, reduce motion, screen-reader names on toolbar buttons.
- Every shortcut can be changed, and every toolbar button shown or hidden.
- One window: files opened while TelescopeView is running show up in the open window.
- Windows "Open with" and Default apps registration, for the current user only.

[Unreleased]: https://github.com/bani4kaskashka/TelescopeView/compare/v1.3.0...HEAD
[1.3.0]: https://github.com/bani4kaskashka/TelescopeView/compare/v1.2.1...v1.3.0
[1.2.1]: https://github.com/bani4kaskashka/TelescopeView/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/bani4kaskashka/TelescopeView/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/bani4kaskashka/TelescopeView/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/bani4kaskashka/TelescopeView/compare/v0.1.4...v1.0.0
[0.1.4]: https://github.com/bani4kaskashka/TelescopeView/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/bani4kaskashka/TelescopeView/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/bani4kaskashka/TelescopeView/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/bani4kaskashka/TelescopeView/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/bani4kaskashka/TelescopeView/releases/tag/v0.1.0
