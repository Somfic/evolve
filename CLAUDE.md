# evolve

Life evolving from one ancestor in a 2D sea, simulated in compute kernels. Written in som (`~/som`); a 3D view with
tria (`~/tria`) comes later. Load `~/som/.claude/skills/som/SKILL.md` before writing `.som` files.

## Running
`nix develop` (or direnv, `direnv allow` once) gives the native libraries. `just` lists the commands, which run the som
CLI from `~/som` (`SOM_HOME`), built first if it changed.
- `just run` opens the window. `EVOLVE_TICKS=20000 just run` runs without one, `EVOLVE_SHOT=sea.png` then saves pictures
  at the end, and `EVOLVE_SEED=2` is another world. `EVOLVE_FONT="JetBrainsMono Nerd Font"` sets the panels' font.
- `EVOLVE_SAVE=old.world` keeps the world it ends with, S in the window saves too, and `EVOLVE_LOAD=old.world just run` goes on
  from one: try a change of the rules on a grown world. A file from before `Creature`, `Genome` or `Act` changed is refused.
- Export, under a followed creature's name, writes its picture and JSON to the folder the program runs in.
- `EVOLVE_BLIND=1` makes a world where eyes cost as much but tell nothing, `EVOLVE_NUMB=1` the same for feelers, and in one with `EVOLVE_ALONE=1` nobody mixes genes, with `EVOLVE_AIRLESS=1` oxygen does nothing, with `EVOLVE_MINDLESS=1` brains do nothing, with `EVOLVE_PLAIN=1` the sea has no regions or rocks, with `EVOLVE_HEALTHY=1` nobody falls ill, with `EVOLVE_NIGHTLESS=1` it never gets dark, with `EVOLVE_DUST=1` all that dies is dust at once, with `EVOLVE_HALVES=1` all children are half their parent, with `EVOLVE_ONESIZE=1` bodies grow only part by part, with `EVOLVE_WASTE=1` big bodies cost as much for their size as small ones, with `EVOLVE_LURK=1` a still mouth bites as hard as a fast one, with `EVOLVE_NIBBLE=1` nothing is swallowed whole, with `EVOLVE_HOLLOW=1` stomachs hold nothing, with `EVOLVE_CLEAR=1` leaves cast no shade, with `EVOLVE_PLOD=1` swimming slowly costs as much for each push, with `EVOLVE_BOTH=1` leaves and mouths aren't in each other's way, with `EVOLVE_STILL=1` no deep water comes up: what a trait does without its use is the control
  for whether it's selected.
- `just grow old.world 75000` keeps a grown world, and `just compare old.world EVOLVE_STILL` goes on from it with and without
  something, to see what that does.
- `just test` runs the tests, those of the packages it uses too; `just test . --filter matter` only some.

## Rules that must hold
- **Matter is never made or lost, and only light and the hot vents bring in energy.** Evolution finds any leak and lives off it.
- **The same seed gives the same world.** Move matter and energy in whole units, and never let a result depend on the
  order in which threads or linked lists are gone through.
- **+y is a creature's right**, as y goes down the screen.
- **No code says plant, animal or fungus.** Parts have abilities and costs; the names are the viewer's.

## Where things are
`balance.som` every number that tunes the world, in one place: change those there, and write what follows from another so;
`genome.som` what's inherited and how it mutates; `body.som` a genome grown into parts, and what they can do; `mind.som`
senses and brain; `world.som` water, light and currents, and the sea's regions and rocks (worked out once, from the seed); `life.som` creatures and the tick (everyone asks, then everyone
gets a share); `view.som` the sea and the window (1 to 4 speeds, click to follow, and see what it senses);
`creature.som` how a creature is drawn (looks only: a muscle's wave isn't simulated, just how hard it pushes);
`taxonomy.som` who descends from whom, and species up to kingdoms from that (it only watches, every `ERA`); `names.som` their
names, plain English, not Latin; `tree.som` the family tree's picture, thin lines for extinct ancestors of the living; `saved.som` worlds in files; `brain.som` the followed creature's brain at work; `export.som` one creature as a picture and JSON;
`pane.som` the panels, with `cui`: the world, the legend, who's followed; `tests.som`.
