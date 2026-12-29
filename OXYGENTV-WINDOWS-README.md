# OxygenTV Windows x64 第一版（源码）
基于 MarcoMovie flutter/ Windows端移植手机版 OxygenTV 修改：
- 导航：首页/推荐/直播/追剧/收藏/历史/设置（Alt+1..7，搜索 Ctrl+F）
- 红主题（深红底+红色强调）、OxygenTV名称/图标/品牌图，版本1.0.18
- 设置分类：片源与直播/播放与手势/字幕与弹幕/外观与导航/媒体库与刮削/备份与缓存/关于
- 入口关闭：Emby/Jellyfin/Plex/WebDAV/SMB/AList/本地文件、AI实验室、盘搜、蜘蛛网关、账号页、多端同步、隐私空间、诊断日志
- 保留：影视源、猫源(node)、Python源、直播、本地配置包导入、个人网盘、弹幕、下载、TMDB、备份
未对齐：追剧页暂以收藏内容呈现（无手机版追剧日历数据层）；播放HUD/手势为桌面端原有；手机版头像/VIP首页未移植。
## 构建（二选一）
1. GitHub Actions：把本目录推到你的GitHub仓库，Actions里手动运行 Build OxygenTV Windows x64，下载artifact。
2. 本地Windows：装Flutter 3.38.9、VS2022(C++桌面)、Node22、Python3，双击 build-oxygentv-windows.bat。
Linux无法交叉编译Flutter Windows（官方需Windows+MSVC工具链）。
