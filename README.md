# k-test-snapshot

K 语言的快照回归库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐字节比较文件快照，报告首个差异位置和两端长度。只有显式 update 才原子写回。

## 使用

```k
import test_snapshot from "kense-labs/k-test-snapshot@main";
```

[实际接口](test_snapshot.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个差异位置及无差异样本与各前缀长度。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
