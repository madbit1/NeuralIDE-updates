# Read-only build59 capability check. Does not start a node, open ports or change keys.
& {
    $ErrorActionPreference = 'Stop'
    $Source = '30767c27555f08c2f712f17c96be49e901cc3078'
    $Executable = Join-Path $env:LOCALAPPDATA ('NeuralIDE\PreviewApps\' + $Source + '\NeuralIDE-Windows-x64-Preview.exe')
    if (!(Test-Path -LiteralPath $Executable)) { throw 'Install the build59 test app first.' }
    $Expected = '436cb6fcbe65011ff9f9619945b0f23f0b987b7836633ad5260efb6a5a650ddc'
    if ((Get-FileHash -LiteralPath $Executable -Algorithm SHA256).Hash.ToLowerInvariant() -ne $Expected) { throw 'Installed test binary differs; preserved without execution.' }
    $Report = Join-Path $env:TEMP ('NeuralIDE-node-check-' + [guid]::NewGuid().ToString('N') + '.json')
    $Arguments = @('--check-nodes-report', ('"' + $Report + '"'))
    $Process = Start-Process -FilePath $Executable -ArgumentList $Arguments -Wait -PassThru
    if ($Process.ExitCode -ne 0 -or !(Test-Path -LiteralPath $Report)) { throw 'Node check did not produce a report.' }
    Get-Content -LiteralPath $Report -Raw
    Write-Host ('Saved report: ' + $Report)
    Write-Host 'PASS proves only the named check. BLOCKED or UNVERIFIED means the requested capability has not passed.'
}
