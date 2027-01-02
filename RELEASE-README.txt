Mario & Luigi: Dream Team on PC  --  BRING YOUR OWN GAME
==========================================================

This zip contains NO game files. You need your own decrypted copy of the game
(and optionally its update), dumped from your own 3DS with GodMode9.

1. Double-click "Play Dream Team.exe".
2. Pick your decrypted game (.cia, .3ds, .cci or .cxi).
3. Pick its decrypted update (v1.1), or press Cancel to play without it.
4. The first time, it recompiles the game into PC code (about 20 minutes, hours on a small PC).
   If gcc isn't installed, it offers to install it (MSYS2, about 500 MB).
   After that, every click goes straight to playing.

Controls: your controller works like the 3DS's buttons.
  Right stick click .......... both screens side by side (click again to go back)
  Right stick held in ........ bottom screen off / on
  Left stick ................. steers the special attacks where you tilt the 3DS
  Right stick ................ turns the 3DS in moves that ask for it (F7 flips it)
  Right stick, giant battles . tilts the 3DS the way you push it (spinning duel with Bowser)
  Esc > Sound ................ sliders for volume, music, and sound effects
  F2, or X held a moment ..... the menu: cheats, settings, test spots, save states
  Esc or the Home button ..... Zakuro's menu
  F11 ........................ full screen on / off

Portable mode (keep everything in this folder, nothing in AppData on C:):
  Make a new folder named "portable" next to zakuro.exe, then start
  "Play Dream Team.exe". If you played before, it offers to move your saves,
  settings and recompiled game into it. Remove the folder to go back.

HD textures (optional, bring your own pack made for Citra or Azahar):
  powershell -ExecutionPolicy Bypass -File install-texture-pack.ps1 "C:\path\to\pack.zip"

Source, help and the Zakuro patch:
  https://github.com/meandmydawgcoco-collab/dream-team-pc

Zakuro and 3dsrecomp are by fearkov (MIT, LICENSE-zakuro.txt).
Mario & Luigi: Dream Team is (c) Nintendo / AlphaDream. Not affiliated with Nintendo.

REQUEST A FEATURE
Is there something you'd like to see? Open an issue at
https://github.com/meandmydawgcoco-collab/dream-team-pc/issues/new
and describe it. Feature requests are shared across all of these game ports,
and we'll try to add them to every game, not just this one.
