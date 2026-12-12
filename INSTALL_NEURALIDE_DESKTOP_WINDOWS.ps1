# One-time install of the desktop updater. Existing models, wallet and node data are reused.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Source = '03d7b530048601f26fde5853207597a666475a74'
    $Expected = '4fc3c2279e107ca5b5b6790e0b8fbff902a759a2ffee61f07899c65d4d84246a'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/29c049193e1756d1bececbbf8dd6c521ad96bab9/windows-x64/NeuralIDE-Windows-x64-Preview.exe'
    $InstallRoot = Join-Path $env:LOCALAPPDATA 'NeuralIDE\PreviewApps'
    $VersionFolder = Join-Path $InstallRoot $Source
    foreach ($CheckPath in @((Split-Path $InstallRoot), $InstallRoot, $VersionFolder)) {
        $Item = Get-Item -LiteralPath $CheckPath -Force -ErrorAction SilentlyContinue
        if ($null -ne $Item -and ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Linked installation folder refused; existing data preserved.' }
    }
    New-Item -ItemType Directory -Force -Path $VersionFolder | Out-Null
    $Executable = Join-Path $VersionFolder 'NeuralIDE-Windows-x64-Preview.exe'
    foreach ($CheckPath in @($Executable, (Join-Path $VersionFolder 'installation.json'))) {
        $Item = Get-Item -LiteralPath $CheckPath -Force -ErrorAction SilentlyContinue
        if ($null -ne $Item -and ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Linked installation file refused.' }
    }
    if (!(Test-Path -LiteralPath $Executable)) {
        $Temporary = Join-Path $VersionFolder ('.download-' + [guid]::NewGuid().ToString('N'))
        try {
            Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Temporary
            if ((Get-FileHash -LiteralPath $Temporary -Algorithm SHA256).Hash.ToLowerInvariant() -ne $Expected) {
                throw 'Downloaded update hash differs. Existing application and data were preserved.'
            }
            [IO.File]::Move($Temporary, $Executable)
        }
        finally { if (Test-Path -LiteralPath $Temporary) { Remove-Item -LiteralPath $Temporary } }
    }
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne $Expected) {
        throw 'Existing installation differs. It was preserved without replacement.'
    }
    $Receipt = Join-Path $VersionFolder 'installation.json'
    if (Test-Path -LiteralPath $Receipt) {
        $Installed = Get-Content -LiteralPath $Receipt -Raw | ConvertFrom-Json
        if ($Installed.source_commit -ne $Source -or $Installed.sha256 -ne $Expected -or $Installed.device -ne 'windows-x64') {
            throw 'Existing installation receipt differs; nothing was replaced.'
        }
    }
    else {
        $State = @{source_commit=$Source; device='windows-x64'; sha256=$Expected; publisher_signature_verified=$false; peer_enrolled=$false; nydx_active=$false} | ConvertTo-Json
        $Utf8 = New-Object System.Text.UTF8Encoding($false)
        $Bytes = $Utf8.GetBytes($State)
        $Stream = [IO.File]::Open($Receipt, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
        try { $Stream.Write($Bytes, 0, $Bytes.Length) } finally { $Stream.Dispose() }
    }
    $Shell = New-Object -ComObject WScript.Shell
    foreach ($Folder in @($Shell.SpecialFolders.Item('Desktop'), $Shell.SpecialFolders.Item('Programs'))) {
        $ShortcutPath = Join-Path $Folder 'NeuralIDE Desktop.lnk'
        if (Test-Path -LiteralPath $ShortcutPath) {
            $Previous = $Shell.CreateShortcut($ShortcutPath)
            if (!$Previous.TargetPath.StartsWith($InstallRoot + '\', [StringComparison]::OrdinalIgnoreCase)) {
                $ShortcutPath = Join-Path $Folder ('NeuralIDE Desktop 1.55.1 ' + $Source.Substring(0,8) + '.lnk')
            }
        }
        $Shortcut = $Shell.CreateShortcut($ShortcutPath)
        $Shortcut.TargetPath = $Executable
        $Shortcut.WorkingDirectory = $VersionFolder
        $Shortcut.Description = 'NeuralIDE desktop with built-in App updates'
        $Shortcut.Save()
    }
    Write-Host 'Installed NeuralIDE Desktop 1.55.1. Use the NeuralIDE Desktop shortcut.'
    Write-Host 'Close any older NeuralIDE windows. Models, chat, node identity and wallet were preserved.'
    Start-Process -FilePath $Executable -WorkingDirectory $VersionFolder
}
