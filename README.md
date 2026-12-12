# k-widgets-form

K1221 · 表单状态管理 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

最多 256 个字段，每行一个。Tab 和 Shift+Tab 在可见启用项间循环，Enter 校验所有启用的必填字段，返回事件和首个错误索引。标签与值只借用，读屏文本由调用方播报。未集成窗口系统或实际读屏驱动。

## 使用与验证

在消费项目运行 `k add kense-labs/k-widgets-form` 和 `k lock`，然后在源码中使用 `import widgets_form;`。

[实现](widgets_form.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两字段，表单启用、各字段启用及第二项必填共 16 种组合，首行、可见行数各 0–2，初始焦点无或两个字段之一。用独立真值条件检查提交、焦点、错误通知与累计次数。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
