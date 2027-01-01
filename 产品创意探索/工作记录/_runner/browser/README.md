# 反重力调研浏览器

用 [run-codex.ps1](../run-codex.ps1) 启动 `problem-discovery`。两个 Codex 账号通过 [Playwright Extension](https://chromewebstore.google.com/detail/playwright-extension/mmlmfjhmonkocbjadbfplnigmagldckm) 连接日常 Chrome 的 `Default` 个人资料。网站登录、浏览记录和站内操作由同一份 Chrome 个人资料共享。两个账号各自使用独立的 Codex 配置和输出目录。

| Codex 账号 | Chrome 标签页组 |
| --- | --- |
| 1 | TraceBack-1（蓝色） |
| 2 | TraceBack-2（绿色） |

## 一次授权

本机两个账号共用一份授权。换电脑、换 Windows 用户或轮换令牌后，双击 [setup-auto-connect.cmd](setup-auto-connect.cmd)。在 Playwright 扩展管理页点 Token 旁的复制按钮，切到单独的「TraceBack | Chrome」窗口，粘贴并点「保存并启用」。

令牌由 Windows 当前用户加密保存在 `.state/playwright.dpapi`。浏览器工具启动时单独加载。持有授权的工具可以操作已登录的网站。若要撤销，在扩展管理页点 **Rotate token** 并断开已有连接。令牌失效时重新执行一次授权即可。

## 日常使用

1. 在日常 Chrome 里正常登录要用的网站。也可以双击 [open-login.cmd](open-login.cmd) 打开这几个站点。
2. 按原方式启动调研。两个账号会自动连接并在各自的标签页组工作，授权有效期间无需逐次确认。
3. `Chrome configured` 表示配置已传入。结束时查看 `Browser=` 或 `accN-last-run-meta.json` 的 `browser_result`。若看到 `approval_blocked`、`failed` 或 `unused`，检查报告中浏览器来源的证据。即使网页搜索成功，浏览器也可能没有工作。精确到正文或评论的判断要看实际读取内容。

## 验证连接

在 `_runner` 目录运行 `powershell.exe -NoProfile -File .\run-codex.ps1 -Account 2 -BrowserCheck`。账号 1 将参数换为 `1`。这会使用少量模型额度。检查沿用正式的 Codex 账号、只读沙箱和工具审批配置，日志单独写入 `browser/.state/checks/`，不覆盖调研结果。

检查要求模型通过扩展新建 B 站公开文章标签页、找到指定正文并关闭自建页。缺少任何一步都会返回非零退出码。如果文章下线或内容变化，请同步检查测试网址和匹配词。Chrome 扩展授权和 Codex 工具审批相互独立。仅本启动器列出的调研浏览器工具获得预先授权。

给反重力重写调研提示词时保留这句

> Use built-in web search and the research_browser MCP for read-only research.

`Only use built-in web search` 会关闭本次浏览器集成。直接运行 `codex exec` 不自动加载此配置。

## 维护

浏览器参数在 [ResearchBrowser.ps1](ResearchBrowser.ps1)。换机器时在本目录运行 `npm.cmd ci --ignore-scripts` 恢复依赖，再在对应 Chrome 个人资料中安装扩展。旧的专用 Chrome 数据和按账号分开的输出保留在已被 Git 忽略的 `.state/` 中，请勿打包或同步。
