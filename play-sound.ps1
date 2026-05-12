param(
    [string]$SoundFile = "$PSScriptRoot/sound.wav"
)

if ($env:OS -match "Windows" -or $IsWindows -or $PSVersionTable.PSEdition -eq "Desktop") {
    if (Test-Path -LiteralPath $SoundFile) {
        $player = New-Object System.Media.SoundPlayer($SoundFile)
        $player.PlaySync()
    } else {
        [console]::beep(1000, 300)
    }
} elseif ($IsMacOS) {
    & afplay $SoundFile
} else {
    if (Get-Command aplay -ErrorAction SilentlyContinue) {
        & aplay $SoundFile 2>$null
    } elseif (Get-Command paplay -ErrorAction SilentlyContinue) {
        & paplay $SoundFile 2>$null
    } else {
        [console]::beep(1000, 300)
    }
}
