# dream-team-pc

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
  - **Giant battles** (held like a book on the 3DS): both screens turned on their side. *Not
    checked on screen yet, reports welcome.*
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

## Controls

Your controller works like the 3DS's buttons. On top of that:

| Input | Does |
|---|---|
| Right stick click | Both screens side by side, click again to go back |
| Right stick held in (half a second) | Bottom screen off, hold again for on |
| Touch screen or mouse | Touches the bottom screen wherever it shows |
| Esc / Home button | Zakuro's menu (settings, save states, controls) |
| F11 | Full screen on and off |

## HD textures (optional)

Texture packs for Citra or Azahar work. Get one for your copy of the game yourself, then:

```powershell
powershell -ExecutionPolicy Bypass -File install-texture-pack.ps1 "C:\path\to\pack.zip"
```

It unpacks into `%APPDATA%\zakuro\mods\<title id>\textures`. The default title id is the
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

## What the Zakuro patch adds

[`zakuro-patch/dream-team.patch`](zakuro-patch/dream-team.patch) applies to Zakuro v0.2.33:

- `--recompile <game> [update]`, `--update <file>` and `--title-id <game>` on the command line.
- The smart layout (`crates/zakuro/src/smart_layout.rs`, per game setting `smart_layout`): it
  picks the layout from the game's loaded modules (field, battle, menu, giant battle) and from
  what's on the bottom screen (black with words, dimmed, lit).
- A layout that draws a piece of the bottom screen over the top one (Vulkan).
- Widescreen 3D for games that draw the top screen into a 256x416 buffer, like this one.
- Test tools for headless runs: `ZAKURO_DUMP` (pictures of both screens), `ZAKURO_SCRIPT`
  (pressed buttons from a file), `ZAKURO_SMART` (the layout it would pick).
- The fixes from [face-raiders-pc](https://github.com/meandmydawgcoco-collab/face-raiders-pc)
  (motion controls, right stick aiming, file system services).

## Credits

- [fearkov](https://github.com/fearkov) for Zakuro and 3dsrecomp (MIT, see
  `zakuro-patch/LICENSE-zakuro.txt`).
- Mario & Luigi: Dream Team is © Nintendo / AlphaDream. This project is not affiliated with or
  endorsed by Nintendo. It contains none of their files.

## License

MIT, see [LICENSE](LICENSE). Use it, change it, share it; keep the credit.
