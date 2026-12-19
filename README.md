# zz-kindle墨水屏

给越狱后的 Kindle Paperwhite 4（第十代，固件 5.18.1.1.1）用的**常亮时钟 + 天气看板**。

以 KOReader 桌面看板插件为基础，做了针对墨水屏「插电常亮当时钟」场景的定制。

## 来源与致谢

- 上游插件：[winrich/dashboard.koplugin](https://github.com/winrich/dashboard.koplugin) v3.23
- 定制版本标识：`3.23-clock5`
- 本仓库只保留可在设备上直接使用的成品与本次定制的配套文件，版权归原作者所有，此处为个人使用备份与分享。

## 效果

- 全屏大时钟（整分钟跳动）、公历日期、农历与节气
- 天气（和风天气，未配置时自动降级到免 key 的 Open-Meteo）
- 电量、充电状态、Wi-Fi 状态
- 插电时常亮、不休眠，时钟自动刷新
- 预设城市：南京（32.0603, 118.7969），时区 UTC+8，摄氏度

## 定制点（相对上游）

1. **插电常亮**：关闭自动休眠/待机/自动关机，禁止系统锁屏。
2. **开机自进看板**：插件加载后自动打开，不必手动从菜单进入。
3. **独立心跳刷新**：每整分钟无条件整版重建 + 真 GC16 全刷，绕开上游柔性刷新在部分 PW4 上「只写不清、不显影」的问题，解决「不点屏幕时钟不走」。
4. **页脚版本号**：页脚末尾显示 `v3.23-clock5`，拍照即可确认运行版本。
5. **禁用旧天气插件抢屏**：配套开关文件关闭旧天气锁屏仪表盘的自动弹窗与 Wi-Fi 自动关闭。

## 安装

1. 需要先在 Kindle 上安装 KOReader（越狱环境）。
2. 把本仓库根目录的插件文件复制到 `koreader/plugins/dashboard.koplugin/`（保持目录名不变）。
3. 把 `extras/3-clock-alwayson.lua` 复制到 `koreader/patches/`。
4. 把 `extras/settings-oneshot.lua` 复制到 `koreader/` 根目录（一次性预设，启动读取后自动删除）。
5. 把 `extras/weather-station-off`、`extras/wifi-always-on` 两个空文件复制到 Kindle 根目录 `/mnt/us/`（若没装旧天气锁屏插件可忽略）。
6. 彻底退出并重启 KOReader 生效。

## 目录说明

- 根目录：`dashboard.koplugin` 插件本体（平铺）
- `extras/`：常亮补丁、一次性预设、开关文件

## 使用提示

- 时钟为每分钟跳一次，跳动瞬间墨水屏会轻微闪一下（e-ink 物理特性，无法避免）。
- 长期插电建议用 5W 墙充头；电脑 USB 供电弱，可能无法触发充电。
- KOReader 运行时会占用设备文件系统，传文件前请先退出 KOReader 再插 USB。
