# 有限域契约验证

- 实现提交 `0365d2ff0d8cf129a1c693de7045a4730fa6c4a6`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为逐字节比较文件快照，报告首个差异位置和两端长度。只有显式 update 才原子写回。
- [独立判据及枚举](model.k) 生成 81 个观察值，期望为真的有 45 个，为假的有 36 个。
- 输入边界为8 个差异位置及无差异样本与各前缀长度。
- 契约文件 SHA-256 为 `e923e1c9a0f68e3daeea649f6167ac4286f12b7a34c1052b253e5a59a1d72e31`。

## 结果

```text
states: 161 generated, 81 distinct, 0 left on queue, depth 2
actions (times enabled): Done=80 Evaluate=80
VERDICT: PASS
states: 163 generated, 82 distinct, 0 left on queue, depth 2
actions (times enabled): Done=81 Evaluate=81
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let n = min(a.len, b.len); for i in n { if a[i] != b[i] { return Difference { i, a.len, b.len }; } }` 改为 `    let n = min(a.len, b.len); for i in n { if a[i] == b[i] { return Difference { i, a.len, b.len }; } }` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
