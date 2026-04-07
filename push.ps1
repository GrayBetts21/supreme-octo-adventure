# push.ps1 — add GitHub remote and push from the project folder
$repoPath = "C:\Users\gxb20000\Python"
Set-Location $repoPath

# Make sure git is available
$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
    Write-Host "Git is not available in this terminal. Close VS Code and reopen the terminal, or install Git."
    exit 1
}

$remoteUrl = Read-Host "Enter remote URL (paste full https://... URL)"
if (-not $remoteUrl) {
    Write-Host "No remote URL entered. Exiting."
    exit 1
}

# Add or update origin remote
$existing = & git remote -v 2>$null | Select-String '^origin' -Quiet
if ($existing) {
    git remote set-url origin $remoteUrl
} else {
    git remote add origin $remoteUrl
}

git branch -M main
git push -u origin main
