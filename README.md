# dream-team-pc

> [!WARNING]
> **NEVER run random, untrusted PowerShell scripts from strangers.** Not from issues, comments, Discord or videos.
> A command like `iex (irm ...)` downloads and runs a program from someone else's site, and can take over your PC.
> This project never asks you to paste one: the only PowerShell it uses is in its own files and releases.
> If a comment tells you to run one, don't, and report it.

<a href="https://recomplauncher.com"><picture><source media="(prefers-color-scheme: dark)" srcset="https://recomplauncher.com/assets/press/launcher/badge-light.svg"><img alt="Get it on RecompLauncher" src="https://recomplauncher.com/assets/press/launcher/badge-dark.svg" height="48"></picture></a>

**Mario & Luigi: Dream Team** (Nintendo 3DS) running natively on **Windows 11**, using static
recompilation. Built and tested on a ROG Xbox Ally X with the European version.

> ## 🎮 BRING YOUR OWN GAME
>
> **This repo contains no game files, and it never will.** No ROMs, no CIAs, no `code.bin`,
> no generated code, no compiled game libraries, no textures.
>
> You need your **own** decrypted copy of the game (and, if you like, its update), dumped from
> **your own** 3DS with [GodMode9](https://github.com/d0k3/GodMode9). Please don't ask for game
> files, and don't upload them anywhere, including issues and pull requests.

## What works

- **Boots and plays** at full speed. The game's code is recompiled ahead of time into PC code
  with [fearkov/3dsrecomp](https://github.com/fearkov/3dsrecomp) and runs on a patched
  [fearkov/zakuro](https://github.com/fearkov/zakuro).
- **The v1.1 update** is recompiled together with the game when you pick it.
- **Smart 16:9 widescreen.** The 3D is drawn wider instead of stretched, and the screens
  rearrange themselves by what the game is doing:
  - **Story scenes:** the subtitles the game puts on the bottom screen show at the bottom of the
    top screen.
  - **Exploring:** the bottom screen (map) shows small in the top left corner. It goes away
    while the game dims it, during dialogue.
  - **Battles:** the top screen alone (the bottom one is only a backdrop there).
  - **Menus:** both screens side by side, so they can still be touched.
  - **Giant battles** (held like a book on the 3DS): one continuous 16:9 picture. The part of the
    scene that sat behind the 3DS's hinge, and more to the left and right, is drawn too, and words,
    buttons and health bars keep their shape. Click the right stick, or turn "Widescreen 3D" off
    in the X menu, for the original two screens next to each other.
- **Upscaling:** the launcher sets 5x the 3DS's resolution, which suits a 1080p screen.
- **HD texture packs** made for Citra or Azahar work (bring your own, see below).
- **Shader cache:** compiled shaders are kept per game, so later starts don't redo them.

## Download (one click)

1. Get the latest zip from the
   [Releases page](https://github.com/meandmydawgcoco-collab/dream-team-pc/releases) and unzip
   it anywhere.
2. Double-click **Play Dream Team.exe** and pick your **decrypted** game (`.cia`, `.3ds`, `.cci`
   or `.cxi`). It then asks for the game's decrypted update; pick it, or press Cancel to play
   without it. You can also drag the game onto the exe.
3. The first time, it recompiles your game, which takes about 20 minutes. If the free C compiler
   it needs (gcc, from MSYS2) isn't installed, it offers to install it for you. After that it
   remembers your files, and every later click goes straight to playing.

The zip has the launcher and the patched `zakuro.exe`, and nothing from the game.

### Linux

There's a Linux build too: `dream-team-pc-linux-x64.tar.gz` on the Releases page. It needs no
MSYS2: if your PC has no C compiler, the free Zig compiler is downloaded into Zakuro's own folder
the first time. You need Vulkan drivers (Mesa is fine) and the ALSA sound library (`libasound2`
on Debian and Ubuntu, `alsa-lib` on Arch).

```sh
tar xzf dream-team-pc-linux-x64.tar.gz
./dream-team-pc-linux-x64/play-dream-team.sh /path/to/game.cia /path/to/update.cia
```

The first run recompiles the game (about 20 minutes), later runs go straight to playing. The
recompiled game goes in `~/.local/share/3dsrecomp`, saves and mods in `~/.local/share/zakuro`.
GitHub's machines build it (see `.github/workflows/linux.yml`); it hasn't been tried on a real
Linux PC by me yet, so please report how it goes in the issues.

### Portable mode (keep everything next to the exe)

Normally the game's data goes in your user folders on the C: drive: settings, saves, save states,
texture packs and logs in `%APPDATA%\zakuro`, the recompiled game in `%APPDATA%\3dsrecomp`, and
the shader cache, the recompiler's work files (about 1 GB) and downloaded tools in
`%LOCALAPPDATA%\zakuro` and `%LOCALAPPDATA%\3dsrecomp`.

To keep all of it in the folder you unzipped instead (on another drive or a USB stick, say):

1. Make a new folder named **`portable`** next to `zakuro.exe` and `Play Dream Team.exe`.
2. Double-click **Play Dream Team.exe**. The first time, if you already played before, it offers
   to **move** your saves, settings, save states, texture packs and recompiled game out of the
   AppData folders into `portable`. Say `y` to bring them along (nothing needs recompiling then),
   or `n` to start fresh.

From then on everything is kept in `portable` (its `zakuro` folder holds the saves and settings).
If no C compiler is installed, it offers to download the free Zig compiler into `portable` instead
of installing MSYS2 on C:. To go back to normal, move or rename the `portable` folder (your data
stays inside it; move its `zakuro` and `3dsrecomp` folders back to `%APPDATA%` to keep using it).

Portable mode is for the zip. RecompLauncher keeps its own install and expects the normal folders.

### Or with RecompLauncher

The release zip carries a `recomplauncher.json`, so [RecompLauncher](https://recomplauncher.com)
can install and update it. Its Easy Setup asks for your decrypted game and, optionally, its update,
then recompiles it once (it can fetch the free Zig compiler if your PC has no C compiler). If you
already recompiled with the same files, that step is skipped. Play starts the game full screen.

## Controls

Your controller works like the 3DS's buttons. On top of that:

| Input | Does |
|---|---|
| Right stick click | Both screens side by side, click again to go back |
| Control stick (left stick), in special attacks where you tilt the 3DS | Tilts the 3DS that way, let go and it levels out. In Slingsniper it moves the crosshair: tap for fine aim, hold to speed up. Esc > Aiming has a sensitivity slider for Slingsniper and Star Rocket, and turns it off |
| Control stick (left stick), in giant battles | Slides on the touch screen that way: push left to swing the hammer left, up to jump or dodge. Turning the stick draws a circle. Esc > Aiming turns it off. Choosing an attack is still a tap |
| Right stick, in giant battles | Tilts the 3DS the way you push it, as you see it on screen, and levels it when you let go. For the parts played by tilting, like the spinning duel with giant Bowser. Esc > Aiming has a slider for how far it tilts, and turns it off |
| Right stick, in moves that ask you to turn the 3DS | Turns the 3DS. **F7** flips its directions if they feel the wrong way round |
| Right stick held in (half a second) | Bottom screen off, hold again for on |
| F2, or X held (half a second) during gameplay | The F2 menu: cheats, settings, test spots, save states |
| Tapping the PC's touch screen, or the mouse | Touches the bottom screen wherever it shows, drags too |
| Esc / Home button | Zakuro's menu (settings, save states, controls) |
| F11 | Full screen on and off |

**Sound:** Esc > Sound has three sliders: the overall volume, the music, and the sound effects and voices.

## HD textures (optional)

Texture packs for Citra or Azahar work. Get one for your copy of the game yourself, then:

```powershell
powershell -ExecutionPolicy Bypass -File install-texture-pack.ps1 "C:\path\to\pack.zip"
```

It unpacks into `%APPDATA%\zakuro\mods\<title id>\textures` (or `portable\zakuro\mods\...` in
portable mode). The default title id is the
European version's, `00040000000D9000`; pass yours as a second argument if it's different.

## Build it yourself

You need [Rust](https://rustup.rs), [Git](https://git-scm.com) and gcc from
[MSYS2](https://www.msys2.org) (`pacman -S mingw-w64-ucrt-x86_64-gcc`, then put
`C:\msys64\ucrt64\bin` on your PATH).

```powershell
# Zakuro v0.2.33 with this repo's patch, into .\zakuro
powershell -ExecutionPolicy Bypass -File scripts\build-zakuro.ps1

# recompile your game (with its update, if you have it)
zakuro\target\release\zakuro.exe --recompile "C:\games\dream-team.cia" "C:\games\dream-team-update.cia"

# play
zakuro\target\release\zakuro.exe --update "C:\games\dream-team-update.cia" "C:\games\dream-team.cia"
```

`scripts\make-release.ps1` builds the release zip.

On Linux you need Rust, Git, clang, pkg-config and the ALSA and udev development files
(`sudo apt install build-essential clang git pkg-config libasound2-dev libudev-dev` on Debian and
Ubuntu). No gcc is needed for recompiling: `--download-compiler` fetches Zig if you have none.

```sh
sh scripts/build-zakuro.sh
zakuro/target/release/zakuro --recompile /path/to/game.cia /path/to/update.cia --download-compiler
zakuro/target/release/zakuro --update=/path/to/update.cia /path/to/game.cia
```

## The F2 menu (cheats, settings, test spots, save states)

Press **F2**, or hold **X** for half a second while playing (on the field or in a battle). A tap of X
still goes to the game. In the menu: **LB / RB** (Q / E) switch tabs, the **d-pad** or the left stick
(arrow keys) moves, left and right change a setting, **A** (Enter) picks and **B** (Esc) goes back. The
mouse and a finger work too. The game waits while it's open.

- **Cheats**: game speed (1x, 2x or 4x, no sound while faster), fast text (presses A for you and
  runs at 4x while people talk or subtitles show, picking the first answer to questions), 999,999 coins, all items, beans and gear at 99, max stats for Mario and Luigi,
  infinite mushrooms in battle, infinite HP for Luigi in giant battles, instant battle wins
  (not the final boss), and all Bros. and Luiginary Attacks from the start (they stay once you save). The battle ones wait
  until a battle starts, so they never write into the field's memory. They're for the EU game with
  or without its 1.1 update; for other games the tab only lists cheats from your own Citra cheat file.
- **Settings**, in groups: Picture, Screens, Sound, Controls, Tilting the 3DS and On-screen messages.
  Saved for this game.
  - **Filter**: *Smooth* is the plain picture. *Sharp* sharpens edges and the game's textures
    (which are made of the 3DS's few pixels, so they look soft even at high resolution) without
    adding halos. *Pixels* shows each of the 3DS's own pixels as a square.
  - **Brightness**: *Normal* is the game as it was made; +1 to +6 lift the dark and middle tones
    (black stays black, white stays white), -1 and -2 darken. Also in the Esc menu's settings.
  - **Controls**: every key and controller button can be changed there. **Controller layout** puts A, B, X and Y
    where a Nintendo, Xbox or PlayStation controller has them, or on Auto only calls the buttons what your
    controller calls them. **Pause** picks two controller buttons that pause the game together, and **Esc menu**
    two that open the Esc menu (off until you pick them).
  - **On-screen messages**: how long they stay, their size, and the time between two.
- **Test spots**: jump straight to any of the five giant battles, or warp to 16 areas (8 in the
  real world, 8 dream worlds) to check how the screens look there. They use the game's own
  functions, the ones its story scripts and doors call. Every jump first saves the moment before
  it, and the top row takes you back. Jump while walking around, not during a cutscene. Warps keep
  Mario's position from where you were, so he may start off-screen.
- **Save states**: save to slot 1-9 (d-pad left and right pick the slot) and load any slot. Each
  slot shows where it was saved and how long ago. It asks before it overwrites or loads one.
- **Program**: pause, full screen, reset the game, exit.

Cheats and test spots can break a save. Use them on a spare save file.

## What the Zakuro patch adds

[`zakuro-patch/dream-team.patch`](zakuro-patch/dream-team.patch) applies to Zakuro v0.2.33:

- `--recompile <game> [update]`, `--update <file>` and `--title-id <game>` on the command line.
- The smart layout (`crates/zakuro/src/smart_layout.rs`, per game setting `smart_layout`): it
  picks the layout from the game's loaded modules (field, battle, menu, giant battle) and from
  what's on the bottom screen (black with words, dimmed, lit).
- Giant battles as one 16:9 picture (`crates/zakuro-gpu/src/widescreen.rs`): the game draws both
  screens with one camera, so each half's projection is widened out to the middle and the sides.
- Motion sensors that know when the 3DS is held like a book (`services/hid.rs`).
- The Sharp and Pixels filters also work when the picture is drawn finer than the window. Sharp
  sharpens at the size of one of the console's pixels, so it shows at any resolution.
- A brightness setting (a gamma curve in the present shaders, `brightness` in the settings).
- Portable mode (`crates/zakuro/src/portable.rs`): a `portable` folder next to the program gets
  everything, by pointing `APPDATA`, `LOCALAPPDATA` and `TEMP` (the `XDG_*` folders and `TMPDIR`
  on Linux) at it when Zakuro starts, so Zakuro, 3dsrecomp and the compilers all follow.
- `ZAKURO_SHOT=<file.bmp>` (with `ZAKURO_SHOT_AT=<n>`, `ZAKURO_SHOT_EVERY=<n>`): saves the
  picture as shown in the window, filters and all (Vulkan).
- A layout that draws a piece of the bottom screen over the top one (Vulkan), and for the
  original giant battle view both screens sideways with a blurred backdrop filling the sides.
- The controller menu (`crates/zakuro/src/pad_panel.rs`): cheats (battle ones held back outside
  battles), display settings, test spots and save states. Giant battles start through the game's
  own `FieldSystem` function (vtable slot 17), called between frames by `System::call_guest`, which
  runs one game function in the interpreter. Warps write the field's own map request
  (`FieldMainBase + 0x13D40`).
- Widescreen 3D for games that draw the top screen into a 256x416 buffer, like this one.
- Test tools for headless runs: `ZAKURO_DUMP` (pictures of both screens), `ZAKURO_SCRIPT`
  (pressed buttons from a file), `ZAKURO_SMART` (the layout it would pick), `ZAKURO_PEEK` /
  `ZAKURO_POKE` / `ZAKURO_MEMDUMP` (memory), `ZAKURO_EXPORTS` (the modules' symbols),
  `ZAKURO_SAVE_STATE` / `ZAKURO_LOAD_STATE`, `ZAKURO_SPOT` (jump to a test spot) and
  `--romfs-dump` (your own game's files, to look into, never to share).
- The fixes from [face-raiders-pc](https://github.com/meandmydawgcoco-collab/face-raiders-pc)
  (motion controls, right stick aiming, file system services).

- For RecompLauncher's setup step: `--recompile <game> [update] [--download-compiler]` prints
  `progress` lines, skips the build when the library was already made from the same files, and
  can fetch Zig when no C compiler is found. `--update=<file>` takes the update in one argument.
- Touch screens: a finger on the window touches the bottom screen, like the left mouse button.
- Game speed (2x, 4x) and fast text in the X menu.

## Credits

- [fearkov](https://github.com/fearkov) for Zakuro and 3dsrecomp (MIT, see
  `zakuro-patch/LICENSE-zakuro.txt`).
- The cheat codes come from the community list
  [CTRPF-AR-CHEAT-CODES](https://github.com/iSharingan/CTRPF-AR-CHEAT-CODES) and its contributors.
- Mario & Luigi: Dream Team is © Nintendo / AlphaDream. This project is not affiliated with or
  endorsed by Nintendo. It contains none of their files.

## License

MIT, see [LICENSE](LICENSE). Use it, change it, share it; keep the credit.

## Request a feature

Is there something you'd like to see? [Open an issue](https://github.com/meandmydawgcoco-collab/dream-team-pc/issues/new) and describe it. Feature requests are shared across all of these game ports, and we'll try to add them to every game, not just this one.
