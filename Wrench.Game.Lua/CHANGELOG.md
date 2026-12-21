# Wrench.Game.Lua changelog

## 42.23.0

Promotes 42.23.0-prerelease.2 to stable with a dependency on Wrench.Api 0.1.1 and Wrench.Game.Java 42.23.0. No binding changes since that prerelease.

## 42.23.0-prerelease.2

- Added `MainScreen.GetLabel` and `SetLabel` for named UI labels.
- Annotated `LuaObject.Field<T>` so callers can detect possible null reference returns for missing fields.

## 42.23.0-prerelease.1

**Targets Project Zomboid 42.23.0.** This release updates the bindings from 42.22.2 and depends on `Wrench.Game.Java` 42.23.0-prerelease.1. The first two package version numbers identify the game line. The third tracks binding revisions.

**Rebuild mods that use the previous [0.1.1-prerelease.1 API](https://github.com/ProjectZomboid-Wrench/Wrench.Game/tree/a3e446b802ae36358600102f755c4783bb5251ff).** Removed classes and signatures have no compatibility wrappers.

### Removed

- The timed actions `ISCleanBandage`, `ISCraftAnimAction` and `ISStartCraftProcessorAction` are gone. Remove references to these classes, including any subclasses.
- `ISWorldObjectContextMenu.DoRecipeUsingWaterMenu` is gone. Review context menu hooks that called it.

### Corrected argument types

| Call | Previous argument | 42.23 argument |
| --- | --- | --- |
| `ISTrapMenu.AddAnimalDebug` | `TrapAnimalDefinition animal` | `double animalIndex`, the **one-based** index in `TrapAnimals` |
| `forageClient.ShowForageHalo` | `JavaList<InventoryItem> itemList` | `LuaSequence<InventoryItem> itemTable`, with items in their original order |

The server-side `forageServer.ShowForageHalo` still receives a Java list. Only the client call needs the Lua sequence.

### Added optional parameters

Existing positional calls can omit these arguments after recompiling. Previously compiled binaries reference the old signatures. Update overrides of `GetScrapItemsList` to include the new parameter.

| Call | New trailing parameters, in order |
| --- | --- |
| `ISVehiclePartMenu.OnTakeGasoline` | `item`, `fuelContainerList` |
| `ISMoveableSpriteProps.GetScrapItemsList` | `returnItemsStatic` |
| `ISTakeFuel` constructor and `New` | `unequip` |
| `ISTakeGasolineFromVehicle` constructor and `New` | `unequipSecondary`, `unequipPrimary` |

### Added

- New timed actions include `ISMakeUpUIAction`, `ISChamberRound` and `ISPlugUnplugAction`.
- Context menus gained `ISInventoryPaneContextMenu.OnChamberRound` and `ISWorldObjectContextMenu.OnPlugUnplug`.
- `MultiplayerUI` gained `AddPublicServers`, `UpdatePublicServers`, `IsInternetTabActive`, `UpdatePingSort` and `UpdateVisiblePings`.
- `ISWalkToCursor` gained controller prompts and `OnJoypadPressButton`. The hotbar actions gained `ISAttachItemHotbar.PlayAttachSound` and `ISDetachItemHotbar.PlayDetachSound`.
- New helpers include `ISEnterVehicle.IsPlayerNearPosition`, `ISMoveableSpriteProps.IsThumpableLightSource`, `ISClothingExtraAction.IsValidExtra` and `TwentyEightMinutesLater.EveryOneMinute`.
- `ISFixVehiclePartAction` and `ISPlumbItem` now expose `WaitToStart`. The server wrapper now exposes `forageServer.ShowForageHalo`.
