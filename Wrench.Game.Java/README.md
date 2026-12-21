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
<PackageReference Include="Wrench.Game.Java" Version="42.23.0-prerelease.1" ExcludeAssets="runtime" />
```

[Build and regenerate both bindings](../README.md) · [Changelog](CHANGELOG.md)
