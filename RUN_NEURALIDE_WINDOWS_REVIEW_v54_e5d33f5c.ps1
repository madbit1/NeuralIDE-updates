# Native REVIEW build only; not a production release or app-feed update.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v54-REVIEW-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v54-REVIEW.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/139d4aec7929b1545a18deef20ca03658df29446/NeuralIDE-Windows-x64-v54-e5d33f5c-REVIEW.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'd7328b15a7d0db538d6ad8ab50090255d5c982fa5aab3586b5cfb376b177483b') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne '745f96138015e496601414b7d33bf6989d89156ed000e6aee2356c0c16e6e218') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Write-Host 'REVIEW build. Shared host/student/recovery/reward production gates remain incomplete.'
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v54 REVIEW e5d33f5c (visible Send/Stop) from $AppFolder. Existing app data is reused."
}
