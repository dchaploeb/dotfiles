Add-Type -AssemblyName Microsoft.VisualBasic

Get-ChildItem -LiteralPath "$HOME\tmp" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-14) } |
    ForEach-Object {
        Write-Host "Recycling: $($_.FullName)"
        if ($_.PSIsContainer) {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory(
                $_.FullName, 'OnlyErrorDialogs', 'SendToRecycleBin'
            )
        } else {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                $_.FullName, 'OnlyErrorDialogs', 'SendToRecycleBin'
            )
        }
    }