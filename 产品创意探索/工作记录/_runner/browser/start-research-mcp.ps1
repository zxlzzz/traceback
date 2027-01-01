# This process is dedicated to one MCP server. Keep the token out of Codex's
# environment, TOML, command line, log and the research prompt.
$ErrorActionPreference = 'Stop'
$tokenPath = Join-Path $PSScriptRoot '.state\playwright.dpapi'
try {
    $secret = ConvertTo-SecureString -String ([IO.File]::ReadAllText($tokenPath))
} catch {
    [Console]::Error.WriteLine('Chrome auto-connect unavailable. Run browser\setup-auto-connect.cmd once.')
    exit 1
}
$node = $args[0]
$cli = Join-Path $PSScriptRoot 'node_modules\@playwright\mcp\cli.js'
$options = $args[1..($args.Count - 1)]
try {
    $env:PLAYWRIGHT_MCP_EXTENSION_TOKEN = [Net.NetworkCredential]::new('', $secret).Password
    if ($env:PLAYWRIGHT_MCP_EXTENSION_TOKEN -cnotmatch '^[a-zA-Z0-9_-]{43}$') {
        throw 'Invalid Playwright authorization. Run browser\setup-auto-connect.cmd.'
    }
    & $node $cli @options
    $result = $LASTEXITCODE
} finally {
    Remove-Item -LiteralPath Env:\PLAYWRIGHT_MCP_EXTENSION_TOKEN -ErrorAction SilentlyContinue
    $secret.Dispose()
}
exit $result
