# TLSNotary / MPC-TLS 网页数据验真

> 不改目标网站、不交密码和完整内容，向第三方证明某段 HTTPS 响应确实来自该域名

**别名**　TLSNotary、`tlsn`、MPC-TLS、Web Proofs（Ethereum Foundation 旗下 Privacy & Scaling Explorations 团队开源项目）

**做了什么**　普通 HTTPS（TLS）在客户端和服务器之间使用对称密钥计算校验码，因此用户自己能篡改收到的网页数据并重算校验码，无法向第三方证明“服务器当时真的返回了这段内容”。TLSNotary 让用户在正常访问任意 HTTPS 网站的同时，由独立的 Notary/Verifier 参与加密会话，最终生成一份可验证的加密凭据：证明某段经过选择性打码（redaction）的 HTTP 响应字节确实在指定时间由对应域名的服务器下发，且目标网站无需做任何改动，Notary 也看不到用户的登录凭据或被涂黑的隐私字段。项目已提供 Chrome 扩展（Chrome Web Store）及原生 iOS/Android 客户端。

**实现机制**　核心是两方安全计算（2PC / MPC-TLS）：在 TLS 握手和会话密钥派生阶段，客户端与 Notary/Verifier 共同持有密钥份额，服务器看到的仍是普通 TLS 连接；客户端拿到完整密文与明文后，在本地生成对通信记录的承诺（commitments）与零知识证明（QuickSilver），仅向验证方披露选定的明文字节区间，其余敏感字节保持隐藏。2026 年 4 月起还新增了 Proxy 模式，以不同的信任模型换取更低的带宽与往返开销。浏览器扩展通过 `webRequest` 拦截目标请求的认证头，并在 QuickJS WebAssembly 沙箱中运行站点插件（`.plugin.ts`），由插件声明要访问哪个 API 及披露哪些字段，再经 WebSocket 桥接发起独立的可证明 TLS 连接。

**前提与限制**　
- 截至 2026 年 11 月 Beta 1，协议仍仅支持 **TLS 1.2**，TLS 1.3 列为下一版本优先事项，只开启 TLS 1.3 的网站暂不可用。
- 无法事后给已经结束的普通浏览器流量补签（ArchiveBox 插件文档明确说明其会用当前登录态发起单独请求，不能回溯认证既有 DOM/流量）。
- MPC 模式受上行带宽与序列化往返次数限制（Beta 1 实测 1 KB 请求 / 2 KB 响应下，原生约 48 轮、浏览器 WASM 约 56 轮），对大体积响应做选择性披露开销显著上升（仅做整包不打码的密文承诺时开销才基本与体积无关）。
- 现有浏览器扩展依赖开发者为每个网站预先编写插件脚本指定接口和字段，并非面向普通用户的通用页面操作。
- 若验证方不是亲自参与 MPC，则仍需信任 Notary 未与证明方合谋。

**直接来源**　[官方 FAQ（TLS 对称密钥局限、隐私边界与版本支持）](https://tlsnotary.org/docs/faq/) · [Beta 1 性能报告与 TLS 1.3 路线（2026-11-14）](https://tlsnotary.org/blog/beta1-performance-next-steps/) · [浏览器扩展架构与插件机制文档](https://tlsnotary.org/docs/extension/) · [tlsn-extension 仓库（Chrome 扩展与移动端）](https://github.com/tlsnotary/tlsn-extension) · [ArchiveBox TLSNotary 插件说明（重放而非回溯限制）](https://archivebox.io/plugins/tlsnotary/)

**证据范围**　仅检索并核对了上述官方文档、发布博客与仓库说明，未在本地安装扩展或实跑证明流程。
