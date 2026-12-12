# 有限域契约验证

- 实现提交 `797f17f0607880da83787eef7849c08ae582ce03`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为最多 256 个字段，每行一个。Tab 和 Shift+Tab 在可见启用项间循环，Enter 校验所有启用的必填字段，返回事件和首个错误索引。标签与值只借用，读屏文本由调用方播报。未集成窗口系统或实际读屏驱动。
- [独立判据及枚举](model.k) 生成 432 个观察值，期望为真的有 12 个，为假的有 420 个。
- 输入边界为两字段，表单启用、各字段启用及第二项必填共 16 种组合，首行、可见行数各 0–2，初始焦点无或两个字段之一。用独立真值条件检查提交、焦点、错误通知与累计次数。
- 契约文件 SHA-256 为 `f75083a3374c65061fbda8097b520fb867ae85a527ff2678e9ec9242b7a1a3e4`。

## 结果

```text
states: 863 generated, 432 distinct, 0 left on queue, depth 2
actions (times enabled): Done=431 Evaluate=431
VERDICT: PASS
states: 865 generated, 433 distinct, 0 left on queue, depth 2
actions (times enabled): Done=432 Evaluate=432
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `key == "Enter" && focus >= 0` 改为 `key == "Enter" && focus >= -1` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
