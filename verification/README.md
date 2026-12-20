# 有限域契约验证

- 实现提交 `501ed188babac6203fda6a9ae3bf12216d9d6c87`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为字体排印度量统计器，按上升部、下降部、行距与字距跟踪值精确计算行框高度与文本运行宽。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 6 个，为假的有 18 个。
- 输入边界为字形数、步进宽、字距、上升/下降度量共 48 组排印度量验证。
- 契约文件 SHA-256 为 `2a69a09856328fd047523118237115032b2754b09557d37c352099546ef78df9`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let width = count * adv + (count - 1) * tracking;` 改为 `    let width = count * adv;` 后，第 23 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
