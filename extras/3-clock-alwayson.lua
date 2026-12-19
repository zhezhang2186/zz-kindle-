--[[ 常亮时钟辅助补丁 (2026-12-18)
     主逻辑已内置在 dashboard 插件 init：插件加载后自己打开看板 + 关闭自动休眠。
     这里只做 Kindle 系统级 preventScreenSaver 双保险，不再从外部找插件实例。]]
local UIManager = require("ui/uimanager")
local function keepAwake()
    os.execute("lipc-set-prop com.lab126.powerd preventScreenSaver 1")
end
for _, k in ipairs({
    "auto_suspend_timeout_seconds",
    "auto_standby_timeout_seconds",
    "autoshutdown_timeout_seconds",
}) do
    G_reader_settings:saveSetting(k, -1)
end
G_reader_settings:flush()
UIManager:scheduleIn(2, keepAwake)
