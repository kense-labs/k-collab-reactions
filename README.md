# k-collab-reactions

K1908 · 表情回应 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作消息表情回应幂等管理器，保证同一成员对同一表情的重复重放事件绝不重复累加回应计数。

## 架构与安装

根门面 [`collab_reactions.k`](collab_reactions.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_reactions;`：

```sh
k add kense-labs/k-collab-reactions --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_reactions.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：用户 ID、表情码与重复回应重放共 16 组表情回应验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
