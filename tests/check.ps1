$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$script = Join-Path $root 'run.ps1'
$example = Join-Path $root 'example.txt'
$out = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())
$in = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())
function Assert-Lines([string]$path, [string[]]$expected) {
    $lines = @([IO.File]::ReadAllText($path).Replace("`r`n", "`n").TrimEnd("`n").Split("`n"))
    if (($lines -join '|') -cne ($expected -join '|')) { throw "Unexpected output: $($lines -join ' / ')" }
}
function Test-Case([string]$text, [string[]]$expected) {
    [IO.File]::WriteAllText($in, $text)
    if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out }
    & $script -InputFile $in -OutputFile $out
    Assert-Lines $out $expected
}
try {
    & $script -InputFile $example -OutputFile $out
    Assert-Lines $out @('103 to 104', '106 to 107')
    & { $ErrorActionPreference = 'Continue'; $null = & pwsh -NoProfile -File $script -InputFile $example -OutputFile $out 2>&1 }
    if ($LASTEXITCODE -eq 0) { throw 'Expected an overwrite error.' }
    Test-Case "001, 003, 007`n" @('002', '004 to 006')
    Test-Case "-5, -2, 1`n" @('-4 to -3', '-1 to 0')
    Test-Case "1, 002, 5`n" @('3 to 4')
    Test-Case "4 5 6`n" @('No gaps.')
} finally {
    foreach ($p in $out, $in) { if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p } }
}
