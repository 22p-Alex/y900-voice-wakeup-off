# Y900 语音唤醒关闭

用户要求关闭语音唤醒。目标设备为 `HA2Q67G1`，Android 当前用户为 0。

变更前 `com.oplus.ovoicemanager.wakeup` 的用户状态为 `enabled=0`（默认），版本为 `17.1.242oplusFull`，UID 为 10179。全局 `voice_to_wakeup=0`，但该包仍存在未静音的双声道 16 kHz `VOICE_RECOGNITION` 录音，并通过 UID 10179 → 1041 持有 `AudioIn` partial wake lock。活动服务中 `.oneshot.OVoiceWakeupManager` 被 `com.heytap.health:transport` 绑定，Intent 为 `com.oplus.intent.action.HotWordRecord`。

`disable.sh` 将该独立唤醒包设置为当前用户的 `disabled-user`，随后停止进程。该状态由 Android 包管理器持久保存，无需安装开机模块或重启。语音唤醒以及依赖这个包的健康设备热词唤醒会停止。脚本不卸载 APK，不清除应用数据，不修改其他包或系统设置。

`restore.sh` 将该包的用户启用状态恢复为原来的默认状态。恢复后可通过正常启动语音助手或下一次正常开机重新启动服务；恢复脚本不主动启动录音。

执行前用主机 `sh -n` 检查两个脚本，并提交源码。通过 ADB stdin 将已提交的 `disable.sh` 交给设备的 root BusyBox shell 执行。执行后验证包状态、进程、当前录音配置和防休眠锁，再用短窗口差分确认 CPU 状态。原始诊断记录保留在主工作区 `diagnostics/2026-11-17_y900/voice_wakeup_off/`，不提交原始日志。
