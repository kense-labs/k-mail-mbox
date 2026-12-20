# k-mail-mbox

K0530 · 邮箱归档 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 4155 mbox 归档扫描：识别 "From " 信封行分隔多封邮件、统计 ">From " 转义行并执行最大邮件数保护。

## 架构与安装

根门面 [`mail_mbox.k`](mail_mbox.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mail_mbox;`：

```sh
k add kense-labs/k-mail-mbox --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](mail_mbox.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空归档、单/多封 mbox 邮件、非法起始行、">From " 引用计数与条数上限组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
