# Native REVIEW build only; not a production release or app-feed update.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v54-REVIEW-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v54-REVIEW.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/3371589bf0f2461b405f5057204712d5b207eaec/NeuralIDE-Windows-x64-v54-98ec004d-REVIEW.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'f376a1c727016f430e0ee106b069c804a2face1de8d003403877609a480bf557') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne '30c99102ee373aac84d080f8e5a1a55f6abed2c258f51fd84a1e0e804bb8fd9e') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Write-Host 'REVIEW build. Shared host/student/recovery/reward production gates remain incomplete.'
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v54-REVIEW from $AppFolder. Existing app data is reused."
}
