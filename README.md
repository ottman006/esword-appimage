# e-Sword AppImage for Linux (unofficial)

Run **e-Sword**, the free Windows Bible study app, on Linux as a single
portable AppImage. Download one file, run it, and it sets everything up.

> **Unofficial.** This project is not affiliated with or endorsed by
> e-Sword or Rick Meyers. It does **not** include e-Sword or any Microsoft
> software. Those are downloaded on your computer from their official
> sources during setup.

## How it works

The first time you run the AppImage, it:

1. Creates an `e-Sword-data` folder **next to the AppImage**
2. Builds a private Windows environment (Wine prefix) inside it
3. Downloads and installs Windows Media Player 11 from Microsoft via
   winetricks (e-Sword requires it)
4. Downloads the official e-Sword installer from e-sword.net and runs it

After that, running the AppImage opens e-Sword directly.

Setup needs an internet connection and can take **5–15 minutes**.

## Usage

```bash
chmod +x e-Sword-x86_64.AppImage
./e-Sword-x86_64.AppImage
```

Your Bibles, notes, and settings live in `e-Sword-data/`, beside the
AppImage. To move or back up e-Sword, copy the AppImage **and** that folder
together. It works on another machine and under a different username.

### Options

| Command | What it does |
|---|---|
| `./e-Sword-x86_64.AppImage --reset` | Deletes `e-Sword-data` and starts setup over |
| `./e-Sword-x86_64.AppImage --winecfg` | Opens Wine settings for this install |

### Installing offline

If you already have the e-Sword installer (`e-sword_XXXX_setup.exe`), put
it in the same folder as the AppImage. Setup will use it instead of
downloading. (Windows Media Player 11 still needs to be downloaded.)

## Requirements

- 64-bit (x86_64) Linux. ARM is not supported.
- FUSE, which most distros include (otherwise run with
  `--appimage-extract-and-run`)
- The AppImage folder must be on a **Linux filesystem** (ext4, btrfs, …).
  Wine does not work well on NTFS, exFAT, or FAT32.
- `zenity` or `kdialog` for setup dialogs (most desktops have one)

## Notes

- The Windows environment is isolated from your home folder. To import a
  module file manually, place it in `e-Sword-data/prefix/drive_c/` and it
  appears on drive C: in e-Sword. Downloads from e-Sword's own
  **Download** menu work normally.
- If setup fails, details are in `e-Sword-data/setup.log`. Running the
  AppImage again resumes where it left off.

## Building it yourself

```bash
git clone https://github.com/ottman006/esword-appimage.git
cd esword-appimage
bash build.sh
```

Needs `curl`, `tar`, and `cabextract` on the build machine. The build
downloads a portable Wine build, winetricks, and appimagetool.

## Credits and licenses

- Launcher and build scripts: MIT (see `LICENSE`)
- Bundled third-party software: see [`THIRD_PARTY.md`](THIRD_PARTY.md)
- e-Sword © Rick Meyers, from https://www.e-sword.net. Downloaded at
  setup, never redistributed here.
- e-Sword® is a registered trademark of Rick Meyers. Used here only to describe compatibility.
