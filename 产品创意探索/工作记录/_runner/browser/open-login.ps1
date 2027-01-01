param([Parameter(Mandatory = $true)][ValidateSet('1','2')][string]$Account)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'ResearchBrowser.ps1')
$browser = Get-ResearchBrowserSettings -Account $Account
Write-Host "Both accounts use this daily Chrome profile. Sign in manually where needed."
Start-Process -WindowStyle Normal -FilePath $browser.Chrome -ArgumentList @(
    ('--profile-directory="' + $browser.Profile + '"'),
    '--new-window', 'https://www.xiaohongshu.com/explore', 'https://www.bilibili.com/', 'https://x.com/'
)
