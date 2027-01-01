# Both workers use the Chrome profile where the user installed Playwright.
function Get-ResearchBrowserSettings {
    param([Parameter(Mandatory = $true)][ValidateSet('1','2')][string]$Account)

    $node = (Get-Command node.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1).Source
    if (-not $node) {
        # A long-running editor can pass an older PATH to its PowerShell children.
        foreach ($scope in 'Machine','User') {
            foreach ($dir in ([Environment]::GetEnvironmentVariable('Path', $scope) -split ';')) {
                $dir = [Environment]::ExpandEnvironmentVariables($dir.Trim().Trim('"'))
                if ($dir -notmatch '^[a-zA-Z]:[\\/]') { continue }
                $candidate = Join-Path $dir 'node.exe'
                if (Test-Path -LiteralPath $candidate -PathType Leaf) { $node = $candidate; break }
            }
            if ($node) { break }
        }
    }
    if (-not $node) { throw 'Node.js missing from process, machine and user PATH.' }
    $cli = Join-Path $PSScriptRoot 'node_modules\@playwright\mcp\cli.js'
    if (-not (Test-Path -LiteralPath $cli -PathType Leaf)) {
        throw "Restore browser dependencies with npm.cmd ci --ignore-scripts in $PSScriptRoot"
    }
    $state = Join-Path $PSScriptRoot ('.state\acc' + $Account)
    $profile = 'Default'
    $group = "TraceBack-$Account"
    $color = if ($Account -eq '1') { 'blue' } else { 'green' }
    $output = Join-Path $state 'output'
    $chrome = Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'
    if (-not (Test-Path -LiteralPath $chrome -PathType Leaf)) { throw "Chrome missing: $chrome" }

    # TOML literal strings preserve Windows paths through Start-Process and codex -c.
    $powershell = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    $wrapper = Join-Path $PSScriptRoot 'start-research-mcp.ps1'
    $arguments = @('-NoLogo', '-NoProfile', '-NonInteractive', '-File', $wrapper, $node,
        '--extension', '--browser', 'chrome', '--profile-dir-name', $profile,
        '--session-name', $group, '--session-color', $color, '--background',
        '--cdp-timeout', '20000', '--output-dir', $output, '--timeout-navigation', '30000',
        '--timeout-action', '6000', '--idle-timeout', '360000', '--snapshot-mode', 'none')
    $tools = @('browser_navigate','browser_navigate_back','browser_snapshot','browser_find',
        'browser_click','browser_type','browser_press_key','browser_wait_for','browser_tabs',
        'browser_take_screenshot','browser_close')
    if (($node + ($arguments -join '')) -match "['`r`n]") { throw 'Unsupported character in browser path.' }
    $argText = "'" + ($arguments -join "','") + "'"
    $toolText = "'" + ($tools -join "','") + "'"
    # Unattended exec cannot display approval prompts. Keep permissions local to
    # the explicitly listed research tools, including tab creation and navigation.
    $toolRules = ($tools | ForEach-Object { "$_={approval_mode='approve'}" }) -join ','
    $config = "mcp_servers.research_browser={command='$powershell',args=[$argText],enabled_tools=[$toolText],tools={$toolRules},startup_timeout_sec=25,tool_timeout_sec=65}"
    [pscustomobject]@{ Config = $config; Chrome = $chrome; Profile = $profile; Group = $group }
}

function Get-ResearchBrowserResult {
    param([string]$Log, [bool]$JsonEnabled, [switch]$Check)

    # Interpret the actual exec events. A successful process exit also happens
    # when the model falls back to web search after a rejected browser call.
    $ok = 0
    $failed = 0
    $denied = 0
    $reads = 0
    $stage = 0
    if ($JsonEnabled) {
        foreach ($line in ($Log -split "`n")) {
            if ($line -notmatch 'research_browser' -or $line -notmatch 'item\.completed') { continue }
            try { $event = ConvertFrom-Json -InputObject $line -ErrorAction Stop } catch { continue }
            $item = $event.item
            if ($event.type -ne 'item.completed' -or $item.type -ne 'mcp_tool_call' -or $item.server -ne 'research_browser') { continue }
            $body = $item.result.content.text -join "`n"
            if ($item.status -ne 'completed' -or $item.error -or !$item.result -or
                $item.result.is_error -or $item.result.isError -or $body -match '(?m)^### Error\s*$') {
                $failed++
                if ($item.error.message -match 'requires approval') { $denied++ }
                continue
            }
            $ok++
            if ($item.tool -in 'browser_snapshot','browser_find','browser_take_screenshot') { $reads++ }
            if (!$Check) { continue }
            if ($item.tool -eq 'browser_tabs' -and $item.arguments.action -eq 'new' -and
                $item.arguments.url -eq 'https://www.bilibili.com/opus/216565565465074425' -and !$item.arguments.isolatedContext) {
                $stage = 1
            } elseif ($stage -eq 1 -and $item.tool -eq 'browser_find' -and
                      $item.arguments.text -eq '平行剪辑' -and $body -match '(?m)^Found [1-9]\d* match(?:es)? for ' -and
                      $body -match '(?m)^\s*- [^\r\n]*\[ref=[^\]]+\][^\r\n]*平行剪辑') {
                $stage = 2
            } elseif ($stage -eq 2 -and $item.tool -eq 'browser_tabs' -and $item.arguments.action -eq 'close') {
                $stage = 3
            }
        }
    }
    $state = if (!$JsonEnabled) { 'unverified' } elseif ($denied) { 'approval_blocked' }
        elseif ($failed -and !$ok) { 'failed' } elseif ($failed) { 'partial' }
        elseif (!$ok) { 'unused' } elseif (!$reads) { 'no_read' } else { 'read_tools_completed' }
    [pscustomobject]@{
        state = $state
        succeeded = $ok
        failed = $failed
        reads = $reads
        check_passed = if ($Check) { $stage -eq 3 -and !$failed } else { $null }
    }
}
