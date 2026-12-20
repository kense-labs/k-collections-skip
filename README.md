# k-collections-skip

K0089 · 跳表 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

i64 键值有序跳表，以键哈希确定最多 24 层的高度，按键比较，支持插入更新、删除、下界、迭代和节点复用。无随机性或最坏查找复杂度保证，不支持并发写入。

## 架构与安装

公开接口与实现位于 [`collections_skip.k`](collections_skip.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_skip;`：

```sh
k add kense-labs/k-collections-skip --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_skip.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：用与 B+ 树相同的外部操作序列对照独立线性扫描，正逆序插入、更新、14 种删除及 15 个精确或间隙查询。端到端另用两轮 257 键置换逐步检查各层顺序、成员、节点复用和失败保留。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
