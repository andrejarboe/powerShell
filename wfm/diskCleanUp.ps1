# powershell.exe
# pwsh 

Set-StrictMode -Version Latest


Get-Content "$PSScriptRoot/./config.env" | ForEach-Object {
    if ($_ -match '^\s*([^#=]+)\s*=\s*(.+)\s*$') {
        Set-Item -Path "Env:$($matches[1])" -Value $matches[2]
    }
}

Write-Host "hello"
Write-Host "AD user  is: $($env:AD_USERNAME)"

function New-Thing {
    param()
    Write-Host "hello I am new thing"
}

New-Thing

# Invoke-Command -ComputerName wfm\ZTP-ylPCa5g9osG -FilePath ./powerShell/GetHostName.ps1
# Get-Command -Name Get-Alias
# Get-Command -Verb Get
# Get-Command -Verb Get -Noun Content
# Get-Command -Noun Content

# Get-Help Add-Content -Examples

$color = "blue"
$color

Get-Variable

$foo = $null
$foo