[CmdletBinding()]
param(
    [Parameter(Mandatory,Position=0)]
    [string]$InputFile,
    [Parameter(Position=1)]
    [string]$OutputFile = "$([IO.Path]::GetFileNameWithoutExtension($InputFile)).formatted.$([IO.Path]::GetExtension($InputFile))",
    [Parameter(Position=2)]
    [int]$TabStop = 4
)

$IndentLevel = 0
$Output = @()

Get-Content $InputFile -ErrorAction Stop | ForEach-Object {
    $Line = $_.Trim()

    if ($Line -match '^(End|Else)') {
        $IndentLevel=[Math]::Max(0, $IndentLevel - 1)
    }

    $Output += (' ' * ($IndentLevel * $TabStop)) + $Line

    if ($Line -match '^(If .*Then|For\(|While|Repeat|Else).*') {
        ++$IndentLevel
    }
}

$Output | Set-Content $OutputFile