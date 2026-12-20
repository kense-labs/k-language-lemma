# k-language-lemma

K1750 · 词形还原 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于规则与不规则词表的英文词形还原器（支持 -ies/-ing/-ed/-s 形态剥离与最短词干保护）。

## 架构与安装

根门面 [`language_lemma.k`](language_lemma.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_lemma;`：

```sh
k add kense-labs/k-language-lemma --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_lemma.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：词干最短保护长度与规则/不规则/短词样本共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
