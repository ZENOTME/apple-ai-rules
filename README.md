# Apple Intelligence 分流规则

这个 Mihomo 规则集基于 RocM301 的 Apple-AI.list。初始清单取自其 `d51a50f` 版本，后续以本仓库的 `Apple-AI.list` 为准。 [上游清单](https://github.com/RocM301/Apple-Rule/blob/d51a50fd8bf74f42977d01fda9973f9efbb26b1b/Apple-AI.list)

## Clash Mi

在「分流模板 → 规则提供者」新增 `AppleAI`，类型选 `http`，格式选 `mrs`，行为选 `domain`。填入以下 URL。

```text
https://raw.githubusercontent.com/ZENOTME/apple-ai-rules/main/Apple-AI.mrs
```

在规则模板里添加 `RULE-SET,AppleAI` 和 `DOMAIN-KEYWORD,siri`，再在当前订阅的「规则」里选择已有的代理组，把覆写方式设为「覆写-附加到头部」。初始 MRS 保留 18 条精确域名和域名后缀规则。关键词 `siri` 由单独添加的规则匹配。 [Mihomo 规则提供者文档](https://wiki.metacubex.one/zh/config/rule-providers/)

## 维护

修改 `Apple-AI.list` 并提交到 `main`，GitHub Actions 会重新编译、反解核对并更新 `Apple-AI.mrs`。如果增删了 `DOMAIN-KEYWORD`，同步调整客户端里的关键词规则。

本地可以使用已安装的 Mihomo 重新生成文件。

```sh
./build.sh
```

也可以用 `MIHOMO=/path/to/mihomo ./build.sh` 指定内核。
