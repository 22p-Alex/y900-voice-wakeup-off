# Y900 语音唤醒关闭仓库

本仓库从原混合仓库拆出，只保留语音唤醒关闭脚本、恢复脚本和验证记录。

- 当前分支：`main`
- 原始分支：`codex/y900-voice-wakeup-off`
- 原始 tip：`5a287dabab073341a8a388b672e66846174e1a9a`
- 仓库归档：`/Users/22p/Documents/ChatGPT/Andriod-archive`

## 入口

- [操作说明](repairs/2026-11-17_y900/voice_wakeup_off/README.md)
- [关闭脚本](repairs/2026-11-17_y900/voice_wakeup_off/disable.sh)
- [恢复脚本](repairs/2026-11-17_y900/voice_wakeup_off/restore.sh)
- [验证记录](repairs/2026-11-17_y900/voice_wakeup_off/verification.md)

## 验证

```sh
sh -n repairs/2026-11-17_y900/voice_wakeup_off/disable.sh
sh -n repairs/2026-11-17_y900/voice_wakeup_off/restore.sh
```

原始诊断日志保留在本地并排除于 Git。详见 [MIGRATION.md](MIGRATION.md)。
