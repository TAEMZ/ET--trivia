# Merge all food_coffee batches into a single clean JSON array

$root = Split-Path -Parent $PSScriptRoot

# Batch 1: from the clean build artifact (it's a wrapped object with a "questions" key)
$batch1obj = Get-Content "$root\build\app\intermediates\flutter\debug\flutter_assets\assets\questions\food_coffee.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$q1 = $batch1obj.questions

# Batches 2-5: raw JSON arrays in scratch folder
$q2 = Get-Content "$root\scratch\food_coffee_batch_2.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$q3 = Get-Content "$root\scratch\food_coffee_batch_3.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$q4 = Get-Content "$root\scratch\food_coffee_batch_4.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$q5 = Get-Content "$root\scratch\food_coffee_batch_5.json" -Raw -Encoding UTF8 | ConvertFrom-Json

# Combine all into one array
$allQ = @() + $q1 + $q2 + $q3 + $q4 + $q5

Write-Host "Total questions merged: $($allQ.Count)"

# Check for duplicate IDs
$ids = $allQ | ForEach-Object { $_.id }
$dupes = $ids | Group-Object | Where-Object { $_.Count -gt 1 }
if ($dupes) {
    Write-Host "DUPLICATE IDs found:"
    $dupes | ForEach-Object { Write-Host $_.Name }
} else {
    Write-Host "No duplicate IDs. All clear."
}

# Write final merged file as a plain JSON array (UTF-8, no BOM)
$json = $allQ | ConvertTo-Json -Depth 10 -Compress
# Wrap in array brackets properly
$finalJson = "[$($allQ | ForEach-Object { $_ | ConvertTo-Json -Depth 10 -Compress } | Join-String -Separator ",`n  ")]"

# Use .NET to write UTF-8 without BOM
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText("$root\assets\questions\food_coffee.json", $finalJson, $utf8NoBom)

Write-Host "Done! Written to assets/questions/food_coffee.json"
Write-Host "File size: $((Get-Item "$root\assets\questions\food_coffee.json").Length) bytes"
