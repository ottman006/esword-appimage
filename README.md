# e-Sword AppImage for Linux (unofficial)

Run **e-Sword**, the free Windows Bible study app, on Linux as a single
portable AppImage. Download one file, run it, and it sets everything up.
No Wine setup, no Bottles, no terminal commands required.

Works on **Ubuntu, Linux Mint, Fedora, Bazzite, Pop!_OS, Debian, Arch**, and
other 64-bit Linux distros. Tested with e-Sword 15.2.0.

> **Unofficial.** This project is not affiliated with or endorsed by
> e-Sword or Rick Meyers. It does **not** include e-Sword or any Microsoft
> software. Those are downloaded on your computer from their official
> sources during setup.

## Download

**[⬇ Download the latest release](https://github.com/ottman006/esword-appimage/releases/latest)**

Get `e-Sword-x86_64.AppImage` from the release page. Each release is built
automatically from this repository's source by GitHub Actions.

## Quick start

1. Make a folder for e-Sword (for example `~/Apps/e-Sword`) and put the
   AppImage in it.
2. Make it executable: right-click → **Properties → Permissions → Allow
   executing as program**, or in a terminal:
   ```bash
   chmod +x e-Sword-x86_64.AppImage
   ```
3. Double-click it (or run `./e-Sword-x86_64.AppImage`) and follow the
   setup prompts.

## How it works

The first time you run the AppImage, it:

1. Creates an `e-Sword-data` folder **next to the AppImage**
2. Builds a private Windows environment (Wine prefix) inside it
3. Downloads and installs Windows Media Player 11 from Microsoft via
   winetricks (e-Sword requires it)
4. Downloads the official e-Sword installer from e-sword.net and runs it

After that, running the AppImage opens e-Sword directly.

Setup needs an internet connection and can take **5–15 minutes**. The
progress window shows what it's working on.

## Your data and portability

Your Bibles, notes, and settings live in `e-Sword-data/`, beside the
AppImage. Nothing is written to hidden folders in your home directory.

To move or back up e-Sword, copy the AppImage **and** the `e-Sword-data`
folder together. It works on another computer and under a different
username.

### Options

| Command | What it does |
|---|---|
| `./e-Sword-x86_64.AppImage --reset` | Deletes `e-Sword-data` and starts setup over (removes your Bibles and notes) |
| `./e-Sword-x86_64.AppImage --winecfg` | Opens Wine settings for this install |

### Installing without downloading e-Sword

If you already have the e-Sword installer (`e-sword_XXXX_setup.exe`), put
it in the same folder as the AppImage. Setup will use it instead of
downloading it. (Windows Media Player 11 still needs to be downloaded.)

## Requirements

- 64-bit (x86_64) Linux. ARM is not supported.
- FUSE, which nearly every distro already has. This AppImage uses the
  newer static runtime, so you do **not** need to install `libfuse2`.
  If you see a FUSE error anyway, install your distro's `fuse3` package,
  or run it with `./e-Sword-x86_64.AppImage --appimage-extract-and-run`.
- The AppImage folder must be on a **Linux filesystem** (ext4, btrfs, …).
  Wine does not work well on NTFS, exFAT, or FAT32 drives, which are
  common on USB sticks and Windows partitions.
- `zenity` or `kdialog` for setup dialogs (most desktops have one)

## Troubleshooting

- **Setup failed or was interrupted:** run the AppImage again. It resumes
  where it left off. Details are in `e-Sword-data/setup.log`.
- **Couldn't download the e-Sword installer:** setup will ask you to pick
  the file. Download it from [e-sword.net](https://www.e-sword.net) first.
- **Importing a module file manually:** the Windows environment is
  isolated from your home folder. Place the file in
  `e-Sword-data/prefix/drive_c/` and it appears on drive C: in e-Sword.
  Downloads from e-Sword's own **Download** menu work normally.

## Support

Please report problems with this AppImage on this project's
**[Issues page](https://github.com/ottman006/esword-appimage/issues)**, not
to e-Sword support. e-Sword's author does not support Linux, and this
project is maintained separately.

When reporting a problem, include your Linux distro and the contents of
`e-Sword-data/setup.log`.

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
- Bundled third-party software (Wine, winetricks, cabextract): see
  [`THIRD_PARTY.md`](THIRD_PARTY.md)
- e-Sword © Rick Meyers, from [e-sword.net](https://www.e-sword.net).
  Downloaded at setup, never redistributed here.
- e-Sword® is a registered trademark of Rick Meyers. Used here only to
  describe compatibility.
- If e-Sword blesses your study, consider
  [supporting the e-Sword ministry](https://www.e-sword.net/support.html)
  directly.
