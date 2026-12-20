# k-scene-sky

K1495 · 环境光照贴图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 程序化天空盒与环境光照辐射度求值器，按仰角(-90..90°)与浊度插值天顶/地平/地面辐射度。

## 架构与安装

根门面 [`scene_sky.k`](scene_sky.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_sky;`：

```sh
k add kense-labs/k-scene-sky --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_sky.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：仰角(-100..100°)、浊度(0..12)共 24 组环境光照验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
