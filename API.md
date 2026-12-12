# 模块编译缓存接口草案

建议导入名为 `wasm_cache`。以下为讨论用伪签名，未承诺 K ABI。

```text
cache_module(input, options) -> Result
cache_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 模块与宿主选项，首个夹具使用「为模块编译缓存构造最小有效模块与宿主选项，调用 cache_module。对照组覆盖最小模块和带导入的模块」 |
| 成功 | 返回执行状态或模块信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少导入或预算用尽应受控终止 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
