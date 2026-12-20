# 有限域契约验证

- 实现提交 `2a71cd30199ce15f31c6728e65d2128d1bb523a4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为SPI 同步外设全双工传输器，校验片选（CS）有效、SPI 模式 0..3、发送/接收缓冲等长并回环传输字节。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 4 个，为假的有 26 个。
- 输入边界为片选激活、SPI 模式 0..4 与发送/接收长度组合共 36 组全双工传输校验。
- 契约文件 SHA-256 为 `c2f2ef865a52f9a1200ebb0015bd2f1a8b4eea02b0f660f4df0e49c9628f88fd`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if tx.len == 0 || tx.len != rx_cap {` 改为 `    if tx.len == 0 || tx.len > rx_cap {` 后，第 17 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
