# Native REVIEW build only; not a production release or app-feed update.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v55-ad9f37a6-REVIEW-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v55-REVIEW.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/95462e20caf298b7d13e6063ce0a4113e0ec38ad/NeuralIDE-Windows-x64-v55-ad9f37a6-REVIEW.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'c5709e7f215479c5d94d96682ca76f083a8e7ed26fd01f0c0ffcd51b30d359f5') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'c5db450426cd7d953131033e14cc449392c36209cd1044c81f42fb037e0c4501') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Write-Host 'REVIEW build. Shared host/student/recovery/reward production gates remain incomplete.'
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v55 REVIEW ad9f37a6 (Plugins and learning displays) from $AppFolder. Existing app data is reused."
}
