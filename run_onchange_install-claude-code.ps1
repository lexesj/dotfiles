Write-Host "Installing Claude Code..."

Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression

# The installer puts claude.exe in ~/.local/bin but doesn't add it to PATH.
$BinDir = "$HOME\.local\bin"
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (($UserPath -split ";") -notcontains $BinDir)
{
    Write-Host "Adding $BinDir to the user PATH..."
    [Environment]::SetEnvironmentVariable("Path", (($UserPath.TrimEnd(";"), $BinDir) -join ";"), "User")
}
