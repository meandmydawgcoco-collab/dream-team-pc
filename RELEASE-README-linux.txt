Mario & Luigi: Dream Team on PC (Linux)  --  BRING YOUR OWN GAME
================================================================

This archive contains NO game files. You need your own decrypted copy of the
game (and optionally its update), dumped from your own 3DS with GodMode9.

Needs: a 64-bit Linux with Vulkan drivers (Mesa is fine) and the ALSA sound
library (libasound2 on Debian/Ubuntu, alsa-lib on Arch). No MSYS2, nothing else
to install: if you have no C compiler, the free Zig compiler is downloaded into
Zakuro's own folder the first time.

1. Unpack it anywhere:   tar xzf dream-team-pc-linux-x64.tar.gz
2. Run, with your own decrypted game and, if you like, its decrypted update:
     ./dream-team-pc-linux-x64/play-dream-team.sh /path/to/game.cia /path/to/update.cia
3. The first time, it recompiles the game into PC code (about 20 minutes, hours on a small PC).
   After that the same command goes straight to playing.

Where things go: the recompiled game in ~/.local/share/3dsrecomp, saves and
mods in ~/.local/share/zakuro, settings in ~/.config/zakuro/dream-team-settings.toml.
Portable mode: make a folder named "portable" next to zakuro, and all of that
(and the shader cache, temp files and a downloaded Zig) goes in it instead.

Controls: your controller works like the 3DS's buttons.
  Right stick click .......... both screens side by side (click again to go back)
  Right stick held in ........ bottom screen off / on
  Left stick ................. steers the special attacks where you tilt the 3DS
  Right stick ................ turns the 3DS in moves that ask for it (F7 flips it)
  F2, or X held a moment ..... the menu: cheats, settings, test spots, save states
  Esc or the Home button ..... Zakuro's menu
  F11 ........................ full screen on / off

HD textures (optional, bring your own pack made for Citra or Azahar): unzip it
into ~/.local/share/zakuro/mods/00040000000D9000/textures

The Linux version is built by GitHub's machines and hasn't been tried on a real
Linux PC by the author yet. Please report problems:
  https://github.com/meandmydawgcoco-collab/dream-team-pc/issues

Zakuro and 3dsrecomp are by fearkov (MIT, LICENSE-zakuro.txt).
Mario & Luigi: Dream Team is (c) Nintendo / AlphaDream. Not affiliated with Nintendo.

REQUEST A FEATURE
Is there something you'd like to see? Open an issue at
https://github.com/meandmydawgcoco-collab/dream-team-pc/issues/new
and describe it. Feature requests are shared across all of these game ports,
and we'll try to add them to every game, not just this one.
