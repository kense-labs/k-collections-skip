# k-collections-skip

K0089 · 跳表 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

i64 键值有序跳表，以键哈希确定最多 24 层的高度，按键比较，支持插入更新、删除、下界、迭代和节点复用。无随机性或最坏查找复杂度保证，不支持并发写入。

## 使用与验证

在消费项目运行 `k add kense-labs/k-collections-skip` 和 `k lock`，然后在源码中使用 `import collections_skip;`。

[实现](collections_skip.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

用与 B+ 树相同的外部操作序列对照独立线性扫描，正逆序插入、更新、14 种删除及 15 个精确或间隙查询。端到端另用两轮 257 键置换逐步检查各层顺序、成员、节点复用和失败保留。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
