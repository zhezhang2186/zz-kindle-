-- KOReader one-shot settings: merged on next start, then auto-removed.
-- Nanjing always-on clock dashboard preset (generated 2026-12-18).
return {
  -- === Desktop dashboard (winrich/dashboard.koplugin) ===
  dashboard_city = "南京",
  dashboard_device_tz = "Asia/Shanghai",
  dashboard_screensaver = true,
  dashboard_components = {
    -- 竖屏 C 区放「三天预报」：从明天起三格横排（日期 / 图标 / 高低温 / 现象），内容占每格 75%。
    portrait  = { A = "clock_weather", B = "lunar_term", C = "forecast_3day" },
    landscape = { A = "clock_weather", B = "lunar_term", C = "forecast_3day" },
  },
  -- Clock cadence for always-on clock use
  dashboard_tick_step = 1,
  dashboard_weather_interval = 1800,
  dashboard_low_battery = 0,
  -- Disable all automatic sleep so the clock keeps ticking on AC power
  auto_suspend_timeout_seconds = -1,
  auto_standby_timeout_seconds = -1,
  autoshutdown_timeout_seconds = -1,
  -- Keep the standard sleep screen type (always-on handled by patch)
  screensaver_type = "cover",

  -- === Weather Lockscreen plugin (kept for compatibility, also Nanjing) ===
  weather_location = "32.0603,118.7969",
  weather_location_name = "Nanjing",
  weather_temp_scale = "C",
  weather_display_style = "week",
  weather_api_key = "637e03f814b440f782675255250411",
}
