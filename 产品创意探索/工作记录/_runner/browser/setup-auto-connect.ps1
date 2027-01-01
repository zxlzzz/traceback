# Run once in the interactive Windows account that runs both research workers.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework
$chrome = Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'
$extension = 'chrome-extension://mmlmfjhmonkocbjadbfplnigmagldckm/manage.html'
$folder = Join-Path $PSScriptRoot '.state'
[void][IO.Directory]::CreateDirectory($folder)
$file = Join-Path $folder 'playwright.dpapi'
[xml]$layout = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        Title="TraceBack | Chrome" Width="480" SizeToContent="Height" WindowStartupLocation="CenterScreen"
        ResizeMode="NoResize" FontSize="15" FontFamily="Microsoft YaHei UI">
  <StackPanel Margin="22">
    <TextBlock FontSize="19" FontWeight="SemiBold" Text="为两个调研账号启用自动连接"/>
    <TextBlock Margin="0,12,0,12" TextWrapping="Wrap" Text="在 Chrome 的 Playwright 扩展页，点击 Token 旁边的复制按钮，粘贴到下面。两个账号将能直接使用此 Chrome 的网站登录状态。"/>
    <PasswordBox Name="Secret" Height="34" Padding="5" MaxLength="180"/>
    <TextBlock Name="Info" Margin="0,8,0,16" TextWrapping="Wrap" Text="用当前 Windows 用户加密保存，仅供本项目的浏览器工具使用。"/>
    <StackPanel Orientation="Horizontal" HorizontalAlignment="Right">
      <Button Name="Cancel" IsCancel="True" MinWidth="80" Padding="8,5" Content="取消"/>
      <Button Name="Save" IsDefault="True" Margin="10,0,0,0" MinWidth="110" Padding="8,5" Content="保存并启用"/>
    </StackPanel>
  </StackPanel>
</Window>
'@
$window = [Windows.Markup.XamlReader]::Load([Xml.XmlNodeReader]::new($layout))
$box = $window.FindName('Secret')
$window.FindName('Save').Add_Click({
    $value = $box.Password.Trim() -creplace '^PLAYWRIGHT_MCP_EXTENSION_TOKEN=', ''
    if ($value -cnotmatch '^[a-zA-Z0-9_-]{43}$') {
        $window.FindName('Info').Text = '格式不匹配，请用扩展 Token 旁边的复制按钮。'
        return
    }
    $secure = ConvertTo-SecureString -String $value -AsPlainText -Force
    try {
        $cipher = ConvertFrom-SecureString -SecureString $secure
        [IO.File]::WriteAllText($file, $cipher, [Text.Encoding]::ASCII)
        $window.DialogResult = $true
    } catch {
        $window.FindName('Info').Text = '无法保存，请检查本机用户权限。'
    } finally {
        $secure.Dispose()
        $box.Clear()
        $value = $null
    }
})
$window.Add_ContentRendered({ [void]$box.Focus() })
Start-Process -WindowStyle Normal -FilePath $chrome -ArgumentList @('--profile-directory=Default', $extension)
if ($window.ShowDialog() -ne $true) { exit 1 }
Write-Output 'Saved local Chrome connection for both workers.'
