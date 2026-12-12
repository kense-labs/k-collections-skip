# 有限域契约验证

- 实现提交 `8e2ff1b52b6677b3332b8ef9e1b9a446a9309925`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为i64 键值有序跳表，以键哈希确定最多 24 层的高度，按键比较，支持插入更新、删除、下界、迭代和节点复用。无随机性或最坏查找复杂度保证，不支持并发写入。
- [独立判据及枚举](model.k) 生成 420 个观察值，期望为真的有 334 个，为假的有 86 个。
- 输入边界为用与 B+ 树相同的外部操作序列对照独立线性扫描，正逆序插入、更新、14 种删除及 15 个精确或间隙查询。端到端另用两轮 257 键置换逐步检查各层顺序、成员、节点复用和失败保留。
- 契约文件 SHA-256 为 `6da30ac80381db6b8dbae967271aec29e1993aa3de276cac6eb705c15dffe666`。

## 结果

```text
states: 839 generated, 420 distinct, 0 left on queue, depth 2
actions (times enabled): Done=419 Evaluate=419
VERDICT: PASS
states: 841 generated, 421 distinct, 0 left on queue, depth 2
actions (times enabled): Done=420 Evaluate=420
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `item.key < key` 改为 `item.key <= key` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
