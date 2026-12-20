# k-wasm-cache

K1058 · 模块编译缓存 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WASM 模块编译产物缓存，按内容摘要与引擎 ABI 版本双重键校验命中，防止跨版本误用机器码。

## 架构与安装

根门面 [`wasm_cache.k`](wasm_cache.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_cache;`：

```sh
k add kense-labs/k-wasm-cache --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_cache.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缓存槽位、模块哈希与引擎版本组合共 36 组缓存写入与命中查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
