# Wrench.Game.Java

The `Wrench.Game.Java` package: typed C# wrappers for the Java classes Project Zomboid exposes to Lua. With it, a
[Wrench](https://github.com/ProjectZomboid-Wrench/Wrench) mod can call `IsoPlayer`, `IsoGridSquare`,
`InventoryItem` and the rest of the game the way a Lua mod does, but with types, IntelliSense and compile-time
checks.

```csharp
using Zomboid.Java;
using Zomboid.Java.Characters;

var player = Globals.GetPlayer();
if (player is not null)
    HaloTextHelper.AddGoodText(player, "Hello");
```

## What's in it

- **`Generated/`**: one wrapper per exposed class, in namespaces under `Zomboid.Java` that follow the game's packages
  (`Zomboid.Java.Iso`, `Zomboid.Java.Characters`, `Zomboid.Java.Inventory` and so on). `Globals` holds the Lua global
  functions such as `getPlayer` and `getText`. Only what Lua can reach is wrapped, so a mod can't do anything here that
  a Lua mod couldn't.
- **`Runtime/`**: the base `JavaObject`, `JavaList`, and conversions between Java values and .NET types.

Calls go through Wrench.Host's one-call lookups. Exact type matches and Lua numbers are converted without reflection
or boxing.

Reference the package with `ExcludeAssets="runtime"`. Wrench.Host provides it at runtime:

```xml
<PackageReference Include="Wrench.Game.Java" Version="0.1.1" ExcludeAssets="runtime" />
```

## Building

You need the .NET SDK pinned in `global.json`, and `Wrench.Api` already packed into `../packages/` (see
[Wrench.API](https://github.com/ProjectZomboid-Wrench/Wrench.API)).

```sh
dotnet pack
```

The package goes to `../packages/`. Set `WrenchPackages` to use a different folder and `WrenchApiVersion` to build
against a different `Wrench.Api`.

## Regenerating after a game update

```sh
dotnet run tools/GenerateLuaApi.cs -- /path/to/projectzomboid.jar [/path/to/pz-rosetta-source]
```

This dumps the classes PZ exposes to Lua (`tools/luaapi/LuaApiDump.java`) and rewrites `Generated/`. The jar has no
parameter names or documentation; if you pass a checkout of
[pz-rosetta-source](https://github.com/PZ-Umbrella/pz-rosetta-source) (CC BY 4.0), they come from there.

Regenerate [Wrench.Game.Lua](https://github.com/ProjectZomboid-Wrench/Wrench.Game.Lua) afterwards: it refers to these
types.
