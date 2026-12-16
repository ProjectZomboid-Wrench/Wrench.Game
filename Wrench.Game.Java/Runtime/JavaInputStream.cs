using Wrench;

namespace Zomboid.Java;

/// <summary>
/// A Java <c>java.io.InputStream</c>. Dispose streams you open within the current game callback.
/// Leave borrowed streams open for their owner.
/// </summary>
public class JavaInputStream : JavaObject, IDisposable
{
    internal JavaInputStream(GameObject handle) : base(handle) { }

    /// <summary>Closes the underlying Java stream.</summary>
    public void Close() => JavaCallVoid(this, "close");

    public void Dispose() => Close();
}

/// <summary>A Java <c>java.io.DataInputStream</c> returned by the game's file helpers.</summary>
public sealed class JavaDataInputStream : JavaInputStream
{
    internal JavaDataInputStream(GameObject handle) : base(handle) { }
}
