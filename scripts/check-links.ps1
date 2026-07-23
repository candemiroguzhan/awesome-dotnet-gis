param(
    [string[]]$Files = @(
        "README.md",
        "awesome-dotnet-gis.md",
        "CONTRIBUTING.md",
        "CODE_OF_CONDUCT.md",
        "SECURITY.md",
        "docs/CONTRIBUTION-GUIDELINES.md",
        "docs/RESOURCE-CRITERIA.md",
        "docs/STYLE-GUIDE.md"
    )
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    Write-Error "npx was not found. Install Node.js, then run this script again."
}

$existingFiles = $Files | Where-Object { Test-Path $_ }

if ($existingFiles.Count -eq 0) {
    Write-Error "No Markdown files were found to check."
}

$configPath = Join-Path $env:TEMP "awesome-dotnet-gis-markdown-link-check.json"

$configJson = @'
{
  "timeout": "20s",
  "retryOn429": true,
  "retryCount": 2,
  "fallbackRetryDelay": "30s",
  "ignorePatterns": [
    {
      "pattern": "^https://github.com/candemiroguzhan/awesome-dotnet-gis/"
    },
    {
      "pattern": "^https://img.shields.io/"
    }
  ]
}
'@

[System.IO.File]::WriteAllText(
    $configPath,
    $configJson,
    [System.Text.UTF8Encoding]::new($false)
)

npx --yes markdown-link-check --config $configPath $existingFiles
