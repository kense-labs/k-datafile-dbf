# k-datafile-dbf

K1922 · 历史表格文件 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

dBASE (.dbf) 历史表格文件头与记录区校验器，检查版本字节、小端记录数、头长/行长一致性并统计未删除记录数。

## 架构与安装

根门面 [`datafile_dbf.k`](datafile_dbf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_dbf;`：

```sh
k add kense-labs/k-datafile-dbf --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_dbf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：版本字节、行长与截断记录缓冲共 16 组 DBF 表格解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
