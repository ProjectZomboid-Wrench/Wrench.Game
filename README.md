# Wrench.Game

Typed Project Zomboid bindings for [Wrench](https://github.com/ProjectZomboid-Wrench/Wrench) mods. Both assemblies ship with the loader. The NuGet packages give mods compile-time access to them.

| Package | Use it for | Release notes |
| --- | --- | --- |
| [Wrench.Game.Java](Wrench.Game.Java/) | Java objects exposed to Lua, including players, items and world objects | [Java changelog](Wrench.Game.Java/CHANGELOG.md) |
| [Wrench.Game.Lua](Wrench.Game.Lua/) | Vanilla Lua classes, UI, context menus, timed actions and mod options | [Lua changelog](Wrench.Game.Lua/CHANGELOG.md) |

Lua depends on Java. Both depend on [Wrench.Api](https://github.com/ProjectZomboid-Wrench/Wrench.API).

## Create a mod

Use the .NET 11 SDK. From this checkout, pack and install the [C# template](Wrench.Templates/README.md) once.

```sh
dotnet pack Wrench.Templates -c Release
dotnet new install ../packages/Wrench.Templates.1.0.0.nupkg
```

From your projects directory, run the following commands.

```sh
dotnet new wrenchmod -n MyFirstMod
cd MyFirstMod
dotnet build
```

Copy `bin/Debug/net11.0/pzmod/MyFirstMod` to `~/Zomboid/mods/`. See the generated README for loader setup and prerelease options.

## Build and pack

Use the .NET SDK specified in `global.json`. Run these commands from the repository root.

```sh
dotnet build Wrench.Game.sln
dotnet pack Wrench.Game.sln -c Release
```

Packages go to `../packages/` by default. Set `-p:WrenchPackages=/path/to/packages` to change the output folder and additional restore source.

## Release branches

Use `main` for stable versions and `develop` for prereleases. Run **Build NuGet package** for each binding. The default run uploads a build artifact only. For a joint dry run before the dependencies are on NuGet.org, supply the Wrench.API commit in `api_commit`. The workflow packs that source at the configured API version and stages Java locally for the Lua build.

For publication, leave `api_commit` empty and enable `publish`. Publish Wrench.Api first, then Java, then Lua. Wait for each dependency to become available on NuGet.org. Both branches publish to NuGet.org and GitHub Packages. Only stable packages get GitHub Releases.

The **Templates** choice packs and tests the template independently. It publishes only from `main`. Set its version in `Wrench.Templates/Wrench.Templates.csproj`. Run `tools/test-template.sh ../packages/Wrench.Templates.1.0.0.nupkg` locally with a sibling Wrench checkout, or pass the path to `Wrench.Host/Security` as the second argument.

## Update a single package

Set the package's version in [Directory.Build.props](Directory.Build.props). The first two numbers identify the game line. Java and Lua can ship different binding revisions on that line.

- Change `JavaVersion` for a Java release.
- Change `LuaVersion` for a Lua release. Raise `WrenchGameJavaVersion` only when Lua needs a newer minimum Java version.
- Set `WrenchApiVersion` for the shared API dependency.

When Java's version matches Lua's minimum, the solution builds Lua against the Java project and packs a NuGet dependency on that version. When they differ, Lua restores its declared Java package. To check a Lua-only release against the package even when versions match, use `UsePublishedJava` and a clean package source.

```sh
dotnet pack Wrench.Game.Java/Wrench.Game.Java.csproj -c Release
dotnet pack Wrench.Game.Lua/Wrench.Game.Lua.csproj -c Release -p:UsePublishedJava=true
```

For a joint release requiring a new Java version, pack the solution together. Publish Java first so consumers can restore Lua's dependency.

## Regenerate after a game update

Run the Java generator first. The Lua generator reads the Java registry in this checkout. Both commands replace their project's `Generated/` directory.

```sh
dotnet run tools/GenerateLuaApi.cs -- /path/to/projectzomboid.jar /path/to/pz-rosetta-source
dotnet run tools/GenerateLuaClasses.cs -- /path/to/pz-lua-stubdata /path/to/projectzomboid
```

The Java generator uses the game's exposed class list and `tools/luaapi/LuaApiDump.java`. The optional [pz-rosetta-source](https://github.com/PZ-Umbrella/pz-rosetta-source) checkout supplies parameter names and documentation.

The Lua generator checks vanilla classes and methods against the game's `media/lua` directory. It reads type information from [pz-lua-stubdata](https://github.com/PZ-Umbrella/pz-lua-stubdata) and corrections from [overlay.yml](tools/luaclasses/overlay.yml).

Both data sources are provided by PZ-Umbrella under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
