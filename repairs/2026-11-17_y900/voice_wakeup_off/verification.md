# 2026-11-17 语音唤醒关闭验收

设备 `HA2Q67G1`，Android 用户 0。关闭操作从提交 `80743e0` 中的 `disable.sh` 执行，返回码 0。包状态变为 `enabled=3`（disabled-user）和 `stopped=true`，APK 与应用数据仍保留。

北京时间 11:41:48–11:42:09 的约 20 秒复测确认：

- 原唤醒 PID 13467 在两端快照均不存在，结束快照中无唤醒包进程。
- 当前 Audio Recording Configurations 中没有活动录音。
- PowerManager 中没有 partial wake lock，原 `AudioIn` 已释放。
- `dumpsys activity services com.oplus.ovoicemanager.wakeup` 返回 `(nothing)`，未观察到唤醒服务被重新拉起。
- 当前前台为系统显示设置；整机八核平均 CPU 忙碌率 7.609%，相当于 0.605 核的忙碌时间。Goodnotes 为 7.793% 单核，system_server 为 6.304% 单核，SurfaceFlinger 为 1.688% 单核。

变更前唤醒包约占 11.7% 单核；关闭后该包没有进程，故该包 CPU 开销已经消除。前后其他应用及界面活动不同，不能将整机 CPU 从此前 16.1% 到本次 7.6% 的全部变化归因于本操作，也未进行可归因的节电瓦数对照实验。

第一次脚本使用 `grep -m 1` 提前关闭包信息输出管道，导致 dumpsys 产生 `Broken pipe` 提示，包状态验证及操作本身均成功。状态读取已改为完整消费输出的 BusyBox awk，实际设备读取验证返回码 0、stderr 为空。两个脚本均通过 `sh -n`。未执行恢复脚本或重启；当前停用状态由 Android 包管理器持久保存。

原始操作、状态、CPU 差分及错误记录保留在主工作区 `diagnostics/2026-11-17_y900/voice_wakeup_off/`，不纳入 Git。关闭与恢复脚本及本验收记录使用独立分支 `codex/y900-voice-wakeup-off`，不修改共享工作树的分支与索引。
