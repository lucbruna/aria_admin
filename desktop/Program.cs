using System.Diagnostics;

var baseDir = AppContext.BaseDirectory;
var indexPath = Path.Combine(baseDir, "index.html");

if (!File.Exists(indexPath))
{
    var sourceDir = Directory.GetCurrentDirectory();
    var sourceIndex = Path.Combine(sourceDir, "index.html");
    indexPath = File.Exists(sourceIndex) ? sourceIndex : indexPath;
}

if (!File.Exists(indexPath))
{
    Console.Error.WriteLine("index.html nao encontrado ao lado do Build.exe.");
    return 1;
}

Process.Start(new ProcessStartInfo
{
    FileName = indexPath,
    UseShellExecute = true
});

return 0;
