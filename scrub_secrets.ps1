$workflowsDir = "c:\Users\Eng.Amjed\Downloads\n8n\workflows"
$files = Get-ChildItem -Path $workflowsDir -Filter *.json -Recurse

$patterns = @(
    'pplx-[a-zA-Z0-9]{30,}',
    'sk-[a-zA-Z0-9]{30,}',
    'ghp_[a-zA-Z0-9]{30,}',
    'glpat-[a-zA-Z0-9]{20,}',
    'xox[bap]-[a-zA-Z0-9-]{30,}',
    'SG\.[a-zA-Z0-9._-]{20,}',
    'Bearer\s+[a-zA-Z0-9\-_~+/]{30,}'
)

foreach ($file in $files) {
    try {
        $content = [System.IO.File]::ReadAllText($file.FullName)
        $original = $content
        
        foreach ($pattern in $patterns) {
            $content = [regex]::Replace($content, $pattern, "[REDACTED]")
        }
        
        # Generic replacement for common sensitive keys in JSON
        $sensitiveKeys = @("password", "api_key", "apiKey", "access_token", "secret", "token", "auth_token")
        foreach ($key in $sensitiveKeys) {
            $keyPattern = '\"' + $key + '\"\s*:\s*\"([^\"]+)\"'
            $content = [regex]::Replace($content, $keyPattern, {
                param($m)
                $val = $m.Groups[1].Value
                if ($val -match '^\{\{.*\}\}$' -or $val.Length -lt 4) {
                    return $m.Value
                }
                return '\"' + $key + '\": \"[REDACTED]\"'
            })
        }

        if ($content -ne $original) {
            [System.IO.File]::WriteAllText($file.FullName, $content)
            Write-Host "Scrubbed: $($file.FullName)"
        }
    } catch {
        Write-Error "Failed to process $($file.FullName): $($_.Exception.Message)"
    }
}
