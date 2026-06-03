@echo off
cls
set "BAT_PATH=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { [ScriptBlock]::Create((Get-Content '%~f0' | Select-Object -Skip 6) -join \"`n\").Invoke() }"
exit /b

# --- PowerShell Code Begins Below ---
[Console]::CursorVisible = $false
[Console]::Clear()

$script:A = 0.0
$script:B = 0.0
$chars = ".,-~:;=!*#$@"
$screen = New-Object char[] 1760
$z = New-Object float[] 1760

# Retrieve the file's creation/download time
$fileTime = (Get-Item $env:BAT_PATH).CreationTime.ToString("F")

try {
    while ($true) {
        [Array]::Clear($screen, 0, 1760)
        for ($i=0; $i -lt 1760; $i++) { $screen[$i] = ' ' }
        [Array]::Clear($z, 0, 1760)

        $j = 0.0
        while ($j -lt 6.28) {
            $i = 0.0
            while ($i -lt 6.28) {
                $c = [math]::Sin($i)
                $d = [math]::Cos($j)
                $e = [math]::Sin($A)
                $f = [math]::Sin($j)
                $g = [math]::Cos($A)
                $h = $d + 2
                $D = 1 / ($c * $h * $e + $f * $g + 5)
                $l = [math]::Cos($i)
                $m = [math]::Cos($B)
                $n = [math]::Sin($B)
                $t = $c * $h * $g - $f * $e

                $x = [int](40 + 30 * $D * ($l * $h * $m - $t * $n))
                $y = [int](12 + 15 * $D * ($l * $h * $n + $t * $m))
                $o = $x + 80 * $y
                $N = [int](8 * (($f * $e - $c * $d * $g) * $m - $c * $d * $e - $f * $g - $l * $d * $n))

                if ($y -gt 0 -and $y -lt 22 -and $x -gt 0 -and $x -lt 80 -and $D -gt $z[$o]) {
                    $z[$o] = $D
                    $screen[$o] = $chars[[math]::Max(0, [math]::Min(11, $N))]
                }
                $i += 0.04
            }
            $j += 0.08
        }

        [Console]::SetCursorPosition(0,0)
        Write-Host (-join $screen) -NoNewline
        Write-Host "`n File Downloaded/Created On: $fileTime" -ForegroundColor Cyan
        
        $script:A += 0.04
        $script:B += 0.02
        Start-Sleep -Milliseconds 15
    }
}
finally {
    [Console]::CursorVisible = $true
}

