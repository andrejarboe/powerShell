# My comment
# cmdlet
# 
#
Write-Host "Hello World" -NoNewline
Write-Host "Hello World"

# Get-Command 
# Get-Help
# Get-Help Write-Host

# Piping

"May the fore be with you" | Out-File force.txt

$characterName = "Tommy"
$characterName | Out-File ./force.txt

$characterName.GetType()