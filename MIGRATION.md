# 仓库拆分记录

- 拆分时间：2026-11-19（Asia/Shanghai）
- 来源仓库：`/Users/22p/Documents/ChatGPT/Andriod-archive`
- 来源分支：`codex/y900-voice-wakeup-off`
- 来源 tip：`5a287dabab073341a8a388b672e66846174e1a9a`
- 新仓库：`/Users/22p/Documents/ChatGPT/Andriod-voice`
- 新分支：`main`

## 历史

原分支共有 7 个提交，其中 5 个只涉及手写笔与色彩基线，与语音唤醒无关。本仓库只保留 2 个语音唤醒提交：持久关闭脚本和验证修正。对应关系见 `migration-map.json`。

## 本地证据

`diagnostics/2026-11-17_y900/voice_wakeup_off/` 的 10 份诊断记录从归档复制到本仓库；原始 txt/stderr 按 `.gitignore` 排除。两个脚本通过 `sh -n`。没有重新执行设备写入。
