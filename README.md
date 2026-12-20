# k-cache-loading

K0691 · 按需加载缓存 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按需读穿加载缓存，命中直接返回缓存值，未命中仅加载一次并写入有界缓存，支持满载轮替淘汰。

## 架构与安装

根门面 [`cache_loading.k`](cache_loading.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_loading;`：

```sh
k add kense-labs/k-cache-loading --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_loading.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 1..2、初始缓存键集合与目标键 0..3 共 32 组按需加载。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
