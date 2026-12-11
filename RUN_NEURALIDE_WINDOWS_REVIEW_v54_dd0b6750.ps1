# Native REVIEW build only; not a production release or app-feed update.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v54-REVIEW-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v54-REVIEW.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/b9a7fc8192f6c1ccec3db615169f3db2ab12dfdc/NeuralIDE-Windows-x64-v54-dd0b6750-REVIEW.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne '5729356339ed647283e32df5df25c0ce4008fb6d2b6b5f2df201bd2419c90fe7') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne '3516aaaa7d5b44ba4ea9115b0a1e7874f54e8022d9cc6d23ff7bd1b5614004cd') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Write-Host 'REVIEW build. Shared host/student/recovery/reward production gates remain incomplete.'
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v54 REVIEW dd0b6750 (compact Chat/setup) from $AppFolder. Existing app data is reused."
}
