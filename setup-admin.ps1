$ErrorActionPreference = "Stop"

$username = Read-Host "Choose admin username (3-64 characters)"
if ($username.Length -lt 3 -or $username.Length -gt 64) {
    throw "Username must be between 3 and 64 characters."
}

$securePassword = Read-Host "Choose admin password (12-256 characters)" -AsSecureString
$passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)

try {
    $password = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
    if ($password.Length -lt 12 -or $password.Length -gt 256) {
        throw "Password must be between 12 and 256 characters."
    }

    $env:ADMIN_USERNAME = $username
    $env:ADMIN_PASSWORD = $password
    & node (Join-Path $PSScriptRoot "server.js") --setup-admin
    if ($LASTEXITCODE -ne 0) {
        throw "Admin setup failed."
    }
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
    $password = $null
    Remove-Item Env:ADMIN_USERNAME -ErrorAction SilentlyContinue
    Remove-Item Env:ADMIN_PASSWORD -ErrorAction SilentlyContinue
}
