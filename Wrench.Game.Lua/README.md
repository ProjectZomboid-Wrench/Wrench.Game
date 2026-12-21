# Wrench.Game.Lua

The `Wrench.Game.Lua` package: typed C# access to Project Zomboid's vanilla Lua for
[Wrench](https://github.com/ProjectZomboid-Wrench/Wrench) mods. It covers the Lua classes (`ISBaseTimedAction`,
`ISInventoryPane` and so on), their statics and tables, and helpers for the things mods most often do from Lua.

```csharp
using Zomboid.Lua;
using Zomboid.Lua.ContextMenus;

internal sealed class RoomLightsMenu : WorldMenuFiller
{
    public override void Fill(WorldMenu menu)
    {
        if (menu.Objects.FirstOrDefault()?.GetSquare() is { } square)
            menu.AddOption("Walk here", click => ISTimedActionQueue.Add(new ISWalkToTimedAction(click.Player, square)));
    }
}
```

## What's in it

| Folder | Contents |
|---|---|
| `Generated/` | Wrappers for vanilla's Lua classes and tables, one file per Lua folder (`client.Context.World.g.cs` and so on), under `Zomboid.Lua`. |
| `ContextMenus/` | Adding options to the world and inventory right-click menus: `WorldMenuFiller`, `InventoryMenuFiller`, `InventoryCommand`. |
| `TimedActions/` | Writing your own timed actions in C# (`TimedAction`) and queueing vanilla ones. |
| `Options/` | A mod's page in Mod Options: `ModOptions` with tick boxes, sliders, key binds, combo boxes, text entries, colour pickers, buttons and headings. |
| `Partials/` | Hand-written additions to generated classes. |
| `Runtime/` | `LuaObject`, `LuaClass`, `LuaStatic`, `LuaSequence`, `OneOf` and value conversions. |

Mod Options are declared as fields, in the order they should appear:

```csharp
internal sealed class Options() : ModOptions("UI_MyMod_Title")
{
    public static readonly TickBox Enabled = new("UI_MyMod_Enabled", true);
}
```

Reference the package with `ExcludeAssets="runtime"`. Wrench.Host provides it at runtime:

```xml
<PackageReference Include="Wrench.Game.Lua" Version="42.23.0-prerelease.1" ExcludeAssets="runtime" />
```

[Build and regenerate both bindings](../README.md) · [Changelog](CHANGELOG.md)
