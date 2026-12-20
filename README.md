# k-geometry-voronoi

K1825 · 最近点区域 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二维最近点区域 (Voronoi) 离散平面划分，按欧氏距离平方将网格单元归属至最近站点，拒绝重复站点或非法网格。

## 架构与安装

根门面 [`geometry_voronoi.k`](geometry_voronoi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_voronoi;`：

```sh
k add kense-labs/k-geometry-voronoi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_voronoi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：站点数、重复站点与网格尺寸共 24 组 Voronoi 区域划分验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
