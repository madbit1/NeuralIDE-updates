# Native REVIEW build only; not a production release or app-feed update.
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $Destination = Join-Path $env:LOCALAPPDATA ('NeuralIDE\Updates\v54-CPU-b3e55a3f-REVIEW-' + [guid]::NewGuid().ToString('N').Substring(0,8))
    New-Item -ItemType Directory -Path $Destination | Out-Null
    $Archive = Join-Path $Destination 'NeuralIDE-Windows-v54-REVIEW.zip'
    $Url = 'https://raw.githubusercontent.com/madbit1/NeuralIDE-updates/fda115c4bb0207e13dafe26c71fdb004a2f2f508/NeuralIDE-Windows-x64-v54-b3e55a3f-CPU-REVIEW.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $Archive
    if ((Get-FileHash -LiteralPath $Archive -Algorithm SHA256).Hash.ToLowerInvariant() -ne 'e1763abc8f9fb1667008a8703b8d971d762af936e598823d250c46834504fcf0') {
        throw 'Downloaded package hash differs; nothing was started.'
    }
    $AppFolder = Join-Path $Destination 'app'
    Expand-Archive -LiteralPath $Archive -DestinationPath $AppFolder
    $Executable = Join-Path $AppFolder 'NeuralIDE-Windows-x64-Preview.exe'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne '5631e449b74a7f709c40dec03d09a0945a1a09e2259f810dad4df4dde4c1e892') {
        throw 'Extracted executable hash differs; nothing was started.'
    }
    Write-Host 'REVIEW build. Shared host/student/recovery/reward production gates remain incomplete.'
    Start-Process -FilePath $Executable
    Write-Host "Opened NeuralIDE v54 REVIEW b3e55a3f (CPU compatibility repair) from $AppFolder. Existing app data is reused."
}
