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

$characterName | Select-Object -Property * 

Get-Member -InputObject $characterName 

$Jedi = @('Obi-Won Kenobi', 'Luke Skywalker', 'Yoda', 'Mace Windu')

$Jedi

$Jedi.GetType()

$Jedi[0]
$Jedi[1]
$Jedi[2]
$Jedi[3]
$Jedi[3].Length

$Jedi += 'Qui-Gon Jin'
$Jedi[4]


$FellowshipBeta = @{
    key1 = 'item 1';
    key2 = 'item 2'
}

$FellowshipBeta

$Fellowship = @{
    "Wizard" = 'Gandalf';
    'Hobbit' = 'Frodo';
    'Elf' = 'Legolas'
}

$Fellowship

$Fellowship.Add('Dwarf', 'Gimli')
$Fellowship

$Fellowship.set_Item('Dwarf', 'Bilbo') 

$Fellowship.Remove('Dwarf')
$Fellowship

Write-Host 'What is your favorite gaming system?'
Write-Host '1. option 1'
Write-Host '2. option 2'
Write-Host '3. option 3'
Write-Host '4. option 4'
# $FavSystem = Read-Host -Prompt "What is your favorite gaming system?"


$PokemonCaught = '908'

if ($PokemonCaught -eq 908){
    Write-Host 'Your a Pokemon Master!'
} Else {
    Write-Host 'Go Catch More'
}

$PokemonNum = 320
if ($PokemonNum -ge 1 -and $PokemonNum -le 151){
    Write-Host "Your Pokemon is from Kanto!"
} elseif ($PokemonNum -ge 152 -and $PokemonNum -le 251) {
    Write-Host "Your Pokemon is from Johto!"
} elseif ($PokemonNum -ge 252 -and $PokemonNum -le 386) {
    Write-Host "Your Pokemon is from Hoenn!"
}

$House = "stark"
Switch($House){
    "Targaryen" {
        Write-Host "You're Crazy!!!";
        break
    }"Lannister" {
        Write-Host "You always pay your debts";
        break
    }"Stark" {
        Write-Host "The King of THe North!!!";
        break
    }
}

$HaloPeeps = @('Master Chief', 'Cortana', 'Captin Keys', 'Flood', 'Sgt. Johnson', 'ODST', 'Arbby')

for($counter = 0; $counter -le $HaloPeeps.Length -1; $counter++ ){
    Write-Host "Holy smokes, it's " $HaloPeeps[$counter]   
}

Write-Host "*******************"

foreach($peep in $HaloPeeps){
    Write-Host $peep "has arrived!!!"
}

$Xmen = @('Wolverine', 'Cyclops', 'Professor X', 'Gambit', 'Dr. Jean Grey', 'Storm')
$counter = 0
while ($counter -ne $Xmen.Length) {
    Write-Host $Xmen[$counter]
    $Xmen[$counter].Length
    $counter++
}

$counter = 0
Do {
    Write-Host $Xmen[$counter] 'is a mutant!';
    $counter++;
}while ($counter -ne $Xmen.Length) 

function Test-Spacex {
    [CmdletBinding()] #turns into adv. function
    param(
        [Parameter(Mandatory)]
        [int32]$PingCount 
    )
    Test-Connection 10.25.48.39 -Count $PingCount;
    # Write-Error -Message "Its a Trap!!!" -ErrorAction Stop
}

Test-Spacex

# try {
#     Test-Spacex -ErrorAction Stop;
# } catch {
#     Write-Output "Launch problem!" Write-Output $_
# }

# new file
New-Item -path /home/andre/dev/code/powerShell/yt/ewok.txt -type "file" -value "praise C3PO!"

# new directory  
New-Item -path /home/andre/dev/code/powerShell/yt/ -name "deathstar" -type Directory
New-Item -path /home/andre/dev/code/powerShell/yt/deathstar/ -name "force.txt" -type File

Remove-Item -Path /home/andre/dev/code/powerShell/yt/ewok.txt

Test-Path "C:\home\andre\dev\code\powerShell\yt\"
Test-Path "C:/home/andre/dev/code/powerShell/yt/"
Test-Path "/home/andre/dev/code/powerShell/yt/"
Test-Path "/home/andre/dev/code/powerShell/yt/force.txt"

Rename-Item -Path /home/andre/dev/code/powerShell/yt/deathstar/force.txt -NewName forceWithme.txt