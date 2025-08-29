// comment
/// <summary>XML doc comment</summary>
using System;
using System.Collections.Generic;
using System.Linq;

namespace Example.App;

public interface IGreeter
{
    string Greet(string name);
}

public abstract record Person(string Name, int Age);

public enum Status { Active, Inactive }

[Serializable]
public class Greeter : IGreeter
{
    private const int MAX_COUNT = 10;
    private readonly List<string> _names = new();
    public int Count { get; private set; } = 0;

    public string Greet(string name) => $"Hello, {name}! {Count}";

    public async Task<int> RunAsync<T>(IEnumerable<T> items) where T : class
    {
        var query = from item in items
                    where item != null
                    select item.ToString();
        string verbatim = @"C:\path\file.txt";
        char letter = 'A';
        decimal money = 29.99m;
        object? maybe = null;

        try
        {
            foreach (var value in query.Take(MAX_COUNT))
            {
                if (value is string text && text.Length > 3) { Count++; }
            }
            await Task.Delay(100);
        }
        catch (Exception ex) when (ex is not null)
        {
            throw new InvalidOperationException("failed", ex);
        }
        finally { Console.WriteLine("done"); }

        return Count switch { 0 => -1, > 5 => 5, _ => Count };
    }
}
