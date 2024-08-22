foreach (var fi in new DirectoryInfo("../patches").EnumerateFiles())
{
    Process.Start("git", $"apply {fi.FullName}");
}