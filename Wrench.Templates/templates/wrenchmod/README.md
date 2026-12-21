# WrenchStarter

Edit `Mod.cs` to change what happens when the game starts. Edit the display name, author and description in `mod/42/mod.info`. Keep the ID and DLL name in sync with the project file.

## Try it in game

1. Install the [Wrench loader](https://github.com/ProjectZomboid-Wrench/Wrench) and enable the [Workshop support mod](https://steamcommunity.com/sharedfiles/filedetails/?id=3860339462). The loader is a separate installation.
2. Run `dotnet build` with the .NET 11 SDK.
3. Copy the entire `bin/Debug/net11.0/pzmod/StarterModId` folder into your user profile's `Zomboid/mods/` folder.
4. Enable WrenchStarter in the Mods menu, start a game and look for `Game started` in the Wrench log.

Put shared assets in `mod/common/` and Build 42 files in `mod/42/`. Rebuild and copy the staged folder after making changes.

## Package versions

The project follows stable Wrench.Api 0.1.x and Java and Lua bindings for Build 42.23. To test a prerelease, change the relevant package version in `StarterModId.csproj` to a specific published prerelease or `42.23.*-*` for the latest binding including previews. Use a loader that supplies matching assemblies.
