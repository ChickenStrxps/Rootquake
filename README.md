# Rootquake

**Every tunnel is a seed.** An original Roblox multiplayer prototype.

## Play locally

Install [Rojo 7.6.1](https://github.com/rojo-rbx/rojo/releases/tag/v7.6.1) and [Lune 0.10.5](https://github.com/lune-org/lune/releases/tag/v0.10.5) on PATH. From the repository root run

```sh
lune run tests/run.luau
rojo build default.project.json -o game.rbxlx
```

Open game.rbxlx in Roblox Studio and press Play. Use the built-in movement and proximity controls. Walk to the hillside. Mine nearby blocks with the interaction prompt. Stand clear of the glowing seam. Every fourth dig triggers a bloom in an exposed tunnel. Collect five amber, then refine it at the violet kiln. Dig new stairs if you get stuck.

## Current scope

One handcrafted test space built at server startup. Progress lasts one server session. The test hillside uses individual parts and a shared bloom counter. Large worlds and streaming are future work. No live place is connected.

[World design](DESIGN.md) · [Continuous development brief](CLIMB.md) · [Playtest and release](PLAYTEST.md)

For contributions, include the test output, the gameplay consequence and a before/after clip for visible changes. Use original or licensed assets and document their source.
