using Wrench.Host.Security;

foreach (var path in args)
{
    var violations = ModVetting.Vet(path);
    if (violations.Count > 0)
        throw new InvalidOperationException($"{path}: {string.Join(" | ", violations)}");

    Console.WriteLine($"Passed Wrench vetting: {path}");
}
