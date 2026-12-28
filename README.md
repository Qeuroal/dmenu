# dmenu

基于 X11 的 dmenu 5.4. 独立编译和安装, 可以在任意窗口管理器下使用.

## 构建和安装

需要 Bash、GNU Make、patch、C 编译器、Xlib、Xft、Xinerama 和 Fontconfig 开发文件. 在仓库根目录执行以下命令.

```sh
make
sudo make install
```

默认安装到 `/usr/local`, 包括 dmenu、dmenu_run、dmenu_path、stest 和手册. 运行 `sudo make uninstall` 可卸载. 安装和卸载均支持 `DESTDIR`. 改动源码或补丁后先重新运行 `make`.

## 维护

- [src/](src/) 保存上游源码和许可证. 在 [patch/](patch/) 中按文件名顺序维护补丁.
- `make prepare` 在临时目录应用补丁, 成功后更新 `build/`. `make clean` 清理生成目录和源码归档.
- [01-fuzzymatch.diff](patch/01-fuzzymatch.diff) 默认启用模糊匹配. 使用 `-F` 可关闭.
- [02-fuzzyhighlight.diff](patch/02-fuzzyhighlight.diff) 高亮匹配字符. 使用 `-nhb`、`-nhf` 设置普通项高亮, `-shb`、`-shf` 设置选中项高亮.
- 直接运行 `dmenu_run` 使用本仓库默认配置. 启动器可用命令行参数覆盖字体和颜色, 无需访问其他仓库.
