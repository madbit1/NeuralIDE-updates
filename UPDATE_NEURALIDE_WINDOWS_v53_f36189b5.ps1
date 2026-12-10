& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v53-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v53.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/68c2d8eff3323d7bd8eb0fb2bd98daead63e8945/NeuralIDE-Windows-x64-v53-f36189b5.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'd50424a5b68c8431f246157f5548b4c96c61b650272e1cab8a2c959e31450359') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'da1d19206327082f55bd03b23ffc48e6a84ee019faeb26ee08cf46fd29404cca') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v53 from $AppFolder. Existing app data is reused."
}
