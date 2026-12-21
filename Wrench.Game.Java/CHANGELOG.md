# Wrench.Game.Java changelog

## 42.23.0

Promotes 42.23.0-prerelease.1 to stable with a dependency on Wrench.Api 0.1.1. No binding changes since that prerelease.

## 42.23.0-prerelease.1

**Targets Project Zomboid 42.23.0.** This release updates the bindings from 42.22.2. The first two package version numbers identify the game line. The third tracks binding revisions.

**Rebuild mods that use the previous [0.1.1-prerelease.1 API](https://github.com/ProjectZomboid-Wrench/Wrench.Game/tree/a3c2b616130da7b6cc9f1662d6c87f1638839114).** Removed members have no compatibility wrappers. An existing binary can fail when it calls a missing signature.

### Breaking changes and migration

| Area | What to change |
| --- | --- |
| Game version | Pass a patch number before the suffix in both the constructor and factory, for example `GameVersion.New(42, 23, 0, "")`. Read it with `GetPatch()`. For the version string, use `GetVersionNumber()` in place of `GetGameAndBuildVersion()`. For components, use `GetGameVersion()`. |
| Map and save | Replace `Core.gameMap` and `Core.gameSaveWorld` with `Core.GameMap()` and `Core.GameSaveWorld()`. Pass a string to the corresponding setter overload. |
| Mod files | Replace `Globals.GetModFileWriter(...)` with `Globals.GetModStorage(modId)` and its `Writer` or `Appender`. Check `Exists` before opening if creation is unwanted. Review the storage path and mod access rules. |
| Player flags | `IsoPlayer.GetExtraInfoFlags()` now returns a `Wrench.GameObject` wrapping `PlayerCheats`. The byte setter is gone. Use `IsExtraInfoFlagSet(cheatType)` and `SetExtraInfoFlag(cheatType, flag)` for individual flags. |
| Character modes | Review calls to the removed two-argument overloads of `SetGodMod`, `SetInvisible`, `SetGhostMode` and `SetNoClip`. Use the single-argument setters or `SetCheat` as appropriate. Read the admin tag with `IsShowAdminTag()`. |
| Player files | `IsoPlayer.Load(string)` and `Save(string)` are gone. Pass a Java input stream to `IsoPlayer.Load(JavaInputStream)`. The file helpers below return a compatible subtype. |
| Rendering | `IsoMarkers.RenderIsoMarkers` now takes two integers. Drop the leading render object. Review the removed `IsoCell` and `IsoGridSquare` rendering and visibility APIs below. |
| World objects | `IsoChunk.Blam()` no longer takes coordinates. Drop the hutch argument from the `IsoHutch.NestBox` constructor and `New` factory. |
| Scripts | Drop the final boolean from `ScriptManager.LoadFile`. Review `ScriptType.SetLogEnabled` and `IsLogEnabled` when migrating from `ScriptManager.EnableDebug` and `IsDebugEnabled`. |
| Input streams | `Globals.GetFileInput`, `Globals.GetGameFilesInput` and `ModStorage.DataInput` return `JavaDataInputStream`. Pass streams directly to typed readers. `GameTime.Load` now exposes a separate stream overload alongside its `GameObject` overload. |

### Added

- `JavaDataInputStream` derives from `JavaInputStream`. Use `using` for streams you open so the Java stream closes before your callback returns. Leave borrowed streams open.
- New `GameFile` and `ModStorage` wrappers bring the generated total to 1,024 classes. The bindings now expose 762 globals.
- `GameVersion.Parse`, `Globals.GetCallingModId` and new public server list and ping functions are available.
- Inventory and world wrappers gained item lookup, chunk corruption checks, appliance state and passenger queries.

<details>
<summary>Removed generated declarations by type</summary>

Includes the old side of signature changes. Overloads are grouped by name.

| Type | Members |
| --- | --- |
| `BaseVehicle` | `GetBestSeat` |
| `ClimateColorInfo` | `Load` |
| `ClimateManager` | `Load` |
| `ClimateManager.AirFront` | `Load` |
| `ClimbDownState` | `DIRECTION` |
| `ClimbState` | `DIRECTION` |
| `Core` | `GetGameAndBuildVersion`, `IsPopulateServerListOnStart`, `OptionDoVideoEffects`, `SetPopulateServerListOnStart`, `gameMap`, `gameSaveWorld` |
| `DebugType` | `IsName`, `UnitTest` |
| `DesignationZoneAnimal` | `CreateSurroundingFence` |
| `ErosionMain` | `SnowCheck` |
| `GameTime` | `GetNightTint`, `Load` |
| `GameVersion` | `GameVersion`, `New` |
| `GameWindow` | `ReadInt`, `ReadLong` |
| `Globals` | `ForceSnowCheck`, `GetFileInput`, `GetGameFilesInput`, `GetModFileWriter`, `ResetRegionFile`, `TimerGetKept`, `TimersReset`, `TimersShowMean`, `TimersShowTotal` |
| `IsoCell` | `CalculateVertColoursForTile`, `CollapsibleBuildingSquareAlgorithm`, `DoesSquareHaveValidCutaways`, `FlattenAnyFoliage`, `GetBuildingsInFrontOfMustSeeSquare`, `GetNearestVisibleZombie`, `GetPerPlayerRenderAt`, `IsCollapsibleBuildingSquare`, `IsCutawaySquare`, `NEARESTZOMBIEDISTSQRMAX`, `RenderDebugLighting`, `RenderFloorShading`, `RenderRain`, `RenderShadows`, `RenderSnow`, `RenderTiles`, `ZOMBIESCANBUDGET`, `gridStack`, `perPlayerRender` |
| `IsoChunk` | `Blam`, `UpdateBuildings` |
| `IsoChunkMap` | `RenderBloodForChunks` |
| `IsoFireManager` | `MolotovSmash` |
| `IsoGameCharacter` | `SetGodMod`, `SetInvisible` |
| `IsoGridSquare` | `AddDeferredCharacter`, `GetDeferedCharacters`, `RenderDeferredCharacters`, `RenderFloor`, `RenderMinusFloor`, `RenderRainSplash`, `StartFire` |
| `IsoHutch` | `RemoveHutchObject` |
| `IsoHutch.NestBox` | `NestBox`, `New` |
| `IsoMarkers` | `RenderIsoMarkers` |
| `IsoObject` | `CreateFluidContainersFromSpriteProperties`, `RenderWallTileDepth` |
| `IsoPlayer` | `CalculateShowAdminTag`, `CreatePlayerStats`, `GetExtraInfoFlags`, `Load`, `Save`, `SetExtraInfoFlags`, `SetGhostMode`, `SetLastCheatToggleMillis`, `SetNoClip`, `SetPlayerStats` |
| `IsoSprite` | `Load` |
| `IsoWorld` | `DrawPlayerCone`, `DrawPlayerCone2`, `ReadString`, `mapUseJar` |
| `KeybindId` | `TOGGLE_OLD_RENDERER` |
| `PerformanceSettings` | `NewRoofHiding`, `fboRenderChunk`, `newRoofHiding` |
| `RainManager` | `StartRainSplash`, `StartRaining`, `UpdateServer` |
| `ScriptManager` | `EnableDebug`, `IsDebugEnabled`, `LoadFile` |
| `Stats` | `Load` |
| `ThunderStorm` | `Load` |
| `WeatherPeriod` | `Load` |
| `WeatherPeriod.WeatherStage` | `Load` |
| `WorldGenUtils` | `GetTimerKept`, `ResetTimers`, `ShowTimers`, `ShowTimersTotal` |
| `WorldMarkers` | `RenderGridSquareMarkers` |

</details>

<details>
<summary>Added generated declarations by type</summary>

Includes the new side of signature changes. Overloads are grouped by name.

| Type | Members |
| --- | --- |
| `AnimalVisual` | `IsSkinRemoved` |
| `BaseAmbientStreamManager` | `DoAlarm` |
| `BaseSoundEmitter` | `UpdatePositionsOnly` |
| `BaseVehicle` | `AnyPassenger`, `IsLocalPlayerInVehicle`, `IsPassengerLocalPlayer` |
| `BodyPartSyncPacket` | `GetBooleanVariables`, `GetDistance`, `GetFurthestHitDistance`, `GetHandWeapon`, `GetHitCount`, `GetMovable`, `GetMovableCount`, `GetPlayer`, `GetPlayerId`, `GetPlayerIndex`, `GetPosition`, `GetSafehouse`, `GetTarget`, `GetUsername`, `GetVehicle`, `IsMelee`, `ResetMovable`, `ValidateHitVehicleDistance` |
| `BrokenFences` | `OnTileDefinitionsLoaded` |
| `CharacterSoundEmitter` | `UpdatePositionsOnly` |
| `CheatType` | `GetRequiredSelfCapability`, `IsSetOnGrant` |
| `ClimateColorInfo` | `Load` |
| `ClimateManager` | `Load` |
| `ClimateManager.AirFront` | `Load` |
| `Core` | `GameMap`, `GameSaveWorld`, `InvalidBindingShiftCtrl` |
| `CraftRecipe` | `IsWallLike` |
| `DebugType` | `GetCategoryEntryParentDebugType`, `GetSubCategory`, `Helicopter`, `IsLogToARFEnabled`, `IsLogToLogFilesEnabled`, `IsLogToOutEnabled`, `IsSubEnabled`, `OrWith` |
| `DesignationZone` | `MAX_ZONE_WIDTH_TILES` |
| `DummyCharacterSoundEmitter` | `UpdatePositionsOnly` |
| `Food` | `UpdateInHutch` |
| `GameFile` | `CHEAT_PANEL`, `EMOTES`, `ENTITY_LAYOUT`, `Exists`, `FORAGE_MISSING_ITEMS_LOG`, `HOST`, `INVITED`, `KEYS`, `KEYS_B42`, `LAYOUT`, `LUA_GLOBALS_LOG`, `Lines`, `MOD_LIST_SETTINGS`, `MOD_OPTIONS`, `Name`, `Ordinal`, `SAVED_BUILDS`, `SAVED_OUTFITS`, `STATISTICS_DEBUG_LOG`, `ValueOf`, `Values`, `Writer` |
| `GameMode` | `A_REALLY_CDDA`, `IN_THE_WOODS`, `THE_BUNKER` |
| `GameTime` | `Load`, `MILLISECONDS_PER_MINUTE` |
| `GameVersion` | `GameVersion`, `GetPatch`, `New`, `Parse` |
| `GameWindow` | `ReadInt`, `ReadLong`, `ReadString` |
| `Globals` | `GetCallingModId`, `GetFileInput`, `GetGameFilesInput`, `GetModFileReader`, `GetModStorage`, `GetPublicServersListUpdates`, `GetServerPingUpdates`, `IsHelicopterActive`, `RequestPublicServersList`, `SavePublicServerPings`, `SendDebugRemoveItemFromContainer`, `UpdatePingToServer`, `UpdateVisiblePingToServer` |
| `HandWeapon` | `CanChamberRound`, `GetChamberRoundType` |
| `InventoryContainer` | `GenerateLoot`, `GetItem`, `GetItemCount` |
| `InventoryItem` | `AddToProcessItems`, `GetAttachSound`, `GetDetachSound`, `GetEquipWornOrHotbarParent`, `IsOnGroundOrInAContainer`, `RemoveFromProcessItems` |
| `IsoAnimal` | `SendImmediateToClients` |
| `IsoBuilding` | `RemoveZombies`, `TurnOffLightsAndUnplug` |
| `IsoCell` | `GetChunkIsCorrupt`, `IsPlayerBuildDragModeActive` |
| `IsoChunk` | `Blam`, `IsBlam` |
| `IsoChunkMap` | `RemoveChunk` |
| `IsoCurtain` | `GetCurtainSprite` |
| `IsoDeadBody` | `IsSkinRemoved` |
| `IsoDoor` | `GetCurtainSprite` |
| `IsoGameCharacter` | `GetFirstActiveHotbarRadio`, `SetCheat`, `SetDraggingCorpse` |
| `IsoGridSquare` | `AddCorpse`, `IsOnEastEdgeOfChunk`, `IsOnNorthEdgeOfChunk`, `IsOnSouthEdgeOfChunk`, `IsOnWestEdgeOfChunk`, `IsWindowFrame`, `SpawnWorldInventoryItem`, `UpdateEntityIds` |
| `IsoHutch` | `RemoveEgg`, `ReplaceEgg` |
| `IsoHutch.NestBox` | `NestBox`, `New`, `RemoveEgg`, `ReplaceEgg` |
| `IsoMarkers` | `RenderIsoMarkers` |
| `IsoObject` | `AddItemToObjectSurface`, `CanUnplug`, `IsFridgeOrFreezer`, `IsUnplugged`, `SetIsUnplugged` |
| `IsoPlayer` | `GetExtraInfoFlags`, `GetPlayers`, `GrantCheats`, `IsExtraInfoFlagSet`, `IsSkinRemoved`, `Load`, `PLAYER_CORRUPT_CHUNK_TELEPORT_FAIL`, `PLAYER_CORRUPT_CHUNK_TELEPORT_SUCCESS`, `RevokeUnauthorizedCheats`, `SetExtraInfoFlag`, `TeleportToClosestSpawnPoint`, `TeleportToNonCorruptChunk`, `TeleportToNonCorruptChunkWithinRange`, `UpdateCheats` |
| `IsoPropertyType` | `WINDOW_SHAPE` |
| `IsoRoom` | `ForceAlarm` |
| `IsoSprite` | `Load` |
| `IsoWorld` | `IsHelicopterActive`, `ReadInt`, `ReadString`, `WorldVersion_AdminExtraInfoFlags`, `WorldVersion_ItemCustomColor` |
| `Item` | `GetAttachSound`, `GetChamberRoundType`, `GetDetachSound` |
| `ItemContainer` | `GetFirstActiveHotbarRadio`, `GetItem`, `GetItemCount`, `GetUsesTypeRecurse` |
| `KeybindId` | `CHAMBER_ROUND` |
| `ModStorage` | `Appender`, `DataInput`, `DataOutput`, `Delete`, `Exists`, `List`, `Reader`, `Writer` |
| `ModelKey` | `NUTRITIONIST_MAG_GROUND` |
| `NetTimedActionPacket` | `GetBooleanVariables`, `GetDistance`, `GetFurthestHitDistance`, `GetHandWeapon`, `GetHitCount`, `GetMovable`, `GetMovableCount`, `GetPlayer`, `GetPlayerId`, `GetPlayerIndex`, `GetPosition`, `GetSafehouse`, `GetTarget`, `GetUsername`, `GetVehicle`, `IsMelee`, `ResetMovable`, `ValidateHitVehicleDistance` |
| `ScriptManager` | `LoadFile` |
| `ScriptType` | `Debugln`, `Error`, `IsLogEnabled`, `Noise`, `Println`, `SetLogEnabled`, `Trace`, `Warn` |
| `Stats` | `Load` |
| `SyncPlayerStatsPacket` | `GetBooleanVariables`, `GetDistance`, `GetFurthestHitDistance`, `GetHandWeapon`, `GetHitCount`, `GetMovable`, `GetMovableCount`, `GetPlayer`, `GetPlayerId`, `GetPlayerIndex`, `GetPosition`, `GetSafehouse`, `GetTarget`, `GetUsername`, `GetVehicle`, `IsMelee`, `ResetMovable`, `ValidateHitVehicleDistance` |
| `ThunderStorm` | `Load` |
| `WeatherPeriod` | `Load` |
| `WeatherPeriod.WeatherStage` | `Load` |
| `WornItem` | `IsBandageOrWound` |

</details>
