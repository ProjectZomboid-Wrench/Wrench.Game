#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
package=$(realpath "$1")
security=$(realpath "${2:-$root/../Wrench/Wrench.Host/Security}")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
export DOTNET_CLI_HOME="$work/cli"
export DOTNET_GENERATE_ASPNET_CERTIFICATE=false
dotnet new install "$package"

check_mod() {
    local name=$1 id=$2 author=$3 description=$4
    shift 4
    dotnet new wrenchmod --no-update-check -n "$name" "$@"
    test -d "$name/mod/common"
    dotnet build "$name/$id.csproj" -c Release
    local mod="$name/bin/Release/net11.0/pzmod/$id/42"
    test -d "$mod/../common"
    for line in "name=$name" "id=$id" "author=$author" "description=$description" 'require=\Wrench' "dotnet=dotnet/$id.dll"; do
        grep -Fxq "$line" "$mod/mod.info" || { echo "Missing $line in $mod/mod.info"; exit 1; }
    done
    test "$(find "$mod" -name '*.dll')" = "$mod/dotnet/$id.dll"
    assemblies+=("$work/$mod/dotnet/$id.dll")
}

assemblies=()
check_mod MyFirstMod MyFirstMod Unknown 'A Project Zomboid mod powered by Wrench.'
check_mod 'My First-Mod' My_First_Mod 'Player One' 'My test mod' \
    --mod-author 'Player One' --description 'My test mod'
dotnet run --project "$root/tools/TemplateVetting" -p:SecuritySources="$security" -- "${assemblies[@]}"
