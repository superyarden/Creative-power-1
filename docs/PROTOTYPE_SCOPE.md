# Creative Power — Prototype Scope (Draft)

## Purpose

Build a small, playable prototype of the original Creative Power concept. This is a technical and gameplay proof of concept, not a reduced replacement for the full game.

The prototype should help verify that the core idea works: the player can shape a world, introduce life, and observe the world responding.

## Creative direction

Use a visual and gameplay direction inspired by a combination of:

- **Minecraft:** a readable, block-based 3D world and a clear sense of interacting with the environment.
- **WorldBox:** god-game interactions, world editing, introducing life, and observing systems evolve.

These are reference points. The prototype should still express Creative Power's own identity.

## Core prototype loop

1. Explore and inspect a small world.
2. Create or remove parts of the terrain.
3. Add basic life forms to the world.
4. Let the simulation run.
5. Observe simple consequences of changes in the world.
6. Make further changes and see how the world responds.

## World editing approach

The prototype combines all three terrain-editing approaches:

1. **Individual block editing:** place and remove individual blocks, Minecraft-style.
2. **God-game tools:** use tools or brushes to raise and lower terrain and create or modify features such as water and vegetation.
3. **Combined workflow:** allow both precise block-level changes and broad area edits in the same world.

The two editing modes should work together rather than being separate prototype choices.

## Minimum systems to test

- A small 3D world with block-based or similarly clear terrain.
- Basic camera and world navigation.
- Simple terrain editing.
- A way to add and remove at least one basic type of living creature.
- A simple simulation loop so creatures can move and interact with their environment.
- Basic visual feedback when the player changes the world.

## First living creatures

The first prototype will include exactly three simple creature types:

- Chickens
- Sheep
- Cows

The prototype should test a basic life simulation for these creatures, including:

- Movement around the world.
- Hunger and eating suitable food.
- Reproduction.
- Aging and death.
- Basic interaction with the environment.

Keep the initial behavior simple and understandable. These are the first test creatures, not a limit on the full game's future species.

## Creature visual direction

The first chickens, sheep, and cows should use a hybrid style between **low-poly 3D** and **Minecraft-like blockiness**:

- Clearly 3D models, not 2D sprites.
- Simple, chunky shapes with a block-inspired silhouette.
- Not made entirely from rigid cubes; use some rounded or angled forms to make the animals recognizable and lively.
- Keep the models lightweight and readable at both close and distant camera views.

This is a prototype art direction, not a final art specification.

## Prototype boundaries

To keep the first version achievable, use placeholder art and simple rules where needed. Complex governments, advanced technology, full economies, large ecosystems, multiplayer, progression, and final graphics are outside the first prototype unless later approved.

These are deferred, not removed from the original vision.

## Camera direction

Use a **free camera** that can move around the world and change viewing angle. It should support both close, Minecraft-like exploration and a higher, WorldBox-like overview. The exact controls and camera limits remain to be defined.

## Engine

The prototype will be built with **Godot 4**. The target platforms remain Windows and Android.

## Decisions still open

- Exact camera controls and limits.
- Whether terrain is fully voxel-based or uses another block-like representation.
- First creature type and its behavior.
- Game engine and technical architecture.
- Exact visual style and performance targets.

## Success criteria

The prototype is successful if it demonstrates a stable playable loop in which the player can modify a small world, introduce life, and observe understandable changes without the core systems breaking.

This document describes a proposed first scope. It does not finalize the full game's design.
