# comment
<#
.SYNOPSIS
    Block comment with help keywords.
.PARAMETER Name
    The name to greet.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Name,
    [int]$Count = 10,
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

enum Color { Red; Green; Blue }

class Animal {
    [string]$Name
    hidden [int]$Age = 0
    static [int]$MAX_COUNT = 10

    Animal([string]$name) { $this.Name = $name }

    [string] Speak() {
        return "$($this.Name) says hello"
    }
}

function Get-Square {
    [OutputType([int])]
    param([int]$Value)
    return $Value * $Value
}

$animal = [Animal]::new('Rex')
$numbers = 1..$Count
$map = @{ key = 'value'; 'other' = 2.5; nested = @{ a = $true } }
$text = "Value: $($numbers[0]) `n $env:HOME ${Name}"
$raw = 'single $quoted'
$here = @"
Hello, $Name
"@
$hex = 0xFF

$evens = $numbers | Where-Object { $_ % 2 -eq 0 } | ForEach-Object { Get-Square -Value $_ }

foreach ($item in $numbers) {
    if ($item -gt 2 -and $Force) { continue }
    elseif ($item -eq 3 -or $null -eq $text) { break }
    else { Write-Host $item -ForegroundColor Green }
}

try {
    Write-Output $animal.Speak()
    throw [System.InvalidOperationException]::new('bad')
} catch [System.InvalidOperationException] {
    Write-Error $_.Exception.Message
} finally {
    Write-Verbose "done"
}

switch -Regex ($Name) {
    '^A' { 'starts with A' }
    default { 'other' }
}
