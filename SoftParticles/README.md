# SoftParticles: soft particles in plain UnrealScript

A smoke or fire sprite is flat, and where it goes into a floor you see a hard straight line. With this package each
pixel fades out as it gets close to what is behind it, and the line goes away.

No shader and no engine change. One `SoftParticles.u` (445 KB, stock packages only) works offline and online.

| Renderer | 3369 | 3374 RC3 |
|---|---|---|
| Direct3D 9 | works | works |
| Direct3D 11 | not in this version | works |
| AntiDrv (OpenGL) | not in this version | stays off, it draws no view into a picture |
| Old OpenGL, software | stays off | stays off |
| Direct3D 8 | stays off, nobody has tried it. `bDirect3D8=True` in `SoftParticles.ini` allows it | RC3 switches it to Direct3D 9 |

On an engine that has soft particles of its own (a `UseSoftParticles` setting in the renderer, on or off) it stays off too.

## Playing with it

Copy `SoftParticles.u` and `SoftParticles.ucl` to `System` and pick the mutator **Soft Particles**, or add
`?Mutator=SoftParticles.MutSoftParticles` to the map. A server sends the package to its players by itself.

Type `soft` in the console to see what is on.

| Command | What it does |
|---|---|
| `soft on`, `soft off` | Kept in `SoftParticles.ini`, like the next three. |
| `soft all` | Every effect that can be soft, or only the ones a mod made with `SoftEmitter`. |
| `soft map` | The `Emitter` effects a map has standing around too. Off to begin with. |
| `soft fade 48` | How far from a surface the fading starts, 4 to 120 units. |
| `soft show` | The pictures it works with, in the corner of the screen. |
| `soft demo`, `soft clear` | Steam, fire and black smoke where you are looking, and away with them. |

## Using it in a mod

Make a subclass of `SoftEmitter` (an `xEmitter`) and set it up like any other. `SoftSteam`, `SoftFire` and `SoftSoot`
are examples. The mutator isn't needed for these.

- `Style` has to be Translucent (light smoke, steam, fire), Additive or Subtractive (black smoke).
- Draw the texture on black. If its shape is in the alpha channel, set `bShapeInAlpha`.
- `FadeDistance` is the length of the fade, 0 for the one in the ini.

For a mod that wants every effect soft with a check box of its own, spawn `SoftParticles.SoftStart` on the player's
machine while the box is ticked and destroy it when it isn't. `SoftStart.uc` shows how to do that by name, so the mod
runs without this package too. Ballistic Weapons and KFMod254 do it like this:

- KFMod254: "Soft Explosions and Fire" on the Display page of the settings, on to begin with.
- Ballistic Weapons: the same name under "Heavy On Performance" on the Visual page of its preferences, off to begin
  with. A server that has the package sends it to players who don't.

## What stays hard

- Alpha blended sprites. In an `Emitter` that is most grey smoke and dust (`PTDS_AlphaBlend`), in an `xEmitter` rocket
  and grenade smoke trails, the smoke ring, dirt and blood. An explosion with both gets a soft fireball and keeps the
  hard line in its smoke. About a quarter of the sprite parts in Ballistic Weapons and over a third of KFMod254's are like
  this.
- Beams, lines, meshes and the flat flashes that lie on a wall.
- Any `Emitter` past the 8 that fill the most of the screen, and small ones far away.

An `Emitter` gets one distance for all its sprites. In a wide explosion the ones far from the middle fade a little too
early or too late, and a very bright pile of sprites can still show some of the line.

Very bright pickups (the health cross) come out too near in the depth picture. Smoke in front of one can fade or change
colour a little.

## What it costs

Time for one frame at 1280x720 with three smoke and fire effects in view, 5 seconds each way, done twice:

| Map | Game | Off | On | Cost |
|---|---|---|---|---|
| DM-Rankin | 3374 RC3 | 1.33 ms | 1.60 ms | 0.27 ms |
| DM-Rankin | 3369 | 1.73 ms | 2.03 ms | 0.31 ms |
| ONS-Torlan | 3374 RC3 | 1.13 ms | 1.78 ms | 0.64 ms |
| ONS-Torlan | 3369 | 1.66 ms | 2.38 ms | 0.73 ms |

With `Emitter` effects, four of Ballistic's burning patches of ground in view on DM-Rankin, 3374 RC3, 3 seconds each way:

| Renderer | Off | On | Cost |
|---|---|---|---|
| Direct3D 9 | 1.30 ms | 1.86 ms | 0.56 ms |
| Direct3D 11 | 1.09 ms | 1.43 ms | 0.34 ms |

In a fight, the game held still at 10 to 12 moments and the same scene timed without the package and with it. The cost is
the middle one of those moments, and the worst one:

| Game | Renderer | Frame without it | Cost | Worst |
|---|---|---|---|---|
| Ballistic Weapons, 8 bots, 3369 | Direct3D 9 | 4.3 ms | 1.0 ms | 2.7 ms |
| Ballistic Weapons, 8 bots, 3374 RC3 | Direct3D 9 | 1.9 ms | 0.5 ms | 1.3 ms |
| Ballistic Weapons, 8 bots, 3374 RC3 | Direct3D 11 | 1.5 ms | 0.5 ms | 1.2 ms |
| KFMod254's grenade, incendiary and ground fire, 3374 RC3 | Direct3D 9 | 1.1 ms | 0.5 ms | 1.2 ms |
| KFMod254's grenade, incendiary and ground fire, 3374 RC3 | Direct3D 11 | 1.0 ms | 0.2 ms | 0.7 ms |

Switched off it costs nothing.

A game at 60 fps has 16.7 ms for a frame. With no soft effect in view it costs less than 0.1 ms. These are from
a fast PC, expect more on an old one.

## How it works

Script can't read the depth buffer. Before each frame `SoftDepth` takes the view twice into a small picture, once in
white fog and once in black. The difference between the two is how far away everything is. A grey ramp laid along the
view tells the same for the particle's own pixel. One less the other, times 4 to 32, is how much of the pixel to show.
All of that is one chain of Combiners, 8 texture stages at most, and only `xEmitter` takes such a material.

An `Emitter` only takes a plain texture, but it does let projectors shine on its sprites. So each one gets a projector
(`SoftMask`) with a picture that is black where a surface is too near and white where there is room. It is put on right
before the frame is drawn and taken off right after, so the game itself never sees it.
