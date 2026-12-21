using Wrench;

public sealed class Mod : ModInstance
{
    public override void OnLoad()
    {
        RegisterLuaEvent(LuaEvents.OnGameStart, () => Log.Info("Game started"));
    }
}
