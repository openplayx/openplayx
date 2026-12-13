# 审核演示脚本（待录制）

目标：macOS 1.0.0（61），英文界面。此文件是录制脚本，不代表已经录制视频或完成摄像头实测。

## 准备

- 优先运行送审的构建 61。Mac 需要可用摄像头；第二台设备安装 OpenPlayX，供展示待加入设备二维码。
- 使用专门的演示空间和无敏感信息的媒体库。不要展示日常账号、恢复密钥、来源密码或 Token。
- 若首次创建空间，先完成 Sharing & Sync > Create、同步说明确认及恢复密钥保存；恢复密钥页面不录制。
- Web playback 演示需两台设备在同一局域网，且有浏览器可播放的演示媒体，例如自行创建的 MP4。配对码短期有效，录制时现场生成。

## A. 摄像头：约 45–60 秒

1. 展示 Settings > Sharing & Sync > Devices and viewing groups。
2. 点击 Connect a device，停留展示 Scan the new device QR code 入口。
3. 第二台设备打开 Sharing & Sync > Join from another device > Join，保持二维码页面打开。
4. 在 Mac 点击 Scan the new device QR code，允许摄像头访问；扫描第二台设备二维码。
5. 展示扫描后的设备名称、校验信息和确认页面。确认连接后展示设备列表即可。
6. 如需补充另一入口：Sharing & Sync > Connection management > Bind a Connector > Scan Connector QR code。

英文旁白：
“OpenPlayX uses the Mac camera to scan a pairing QR code. The user opens the scanner explicitly, scans the new device’s code, and reviews the device before confirming the connection.”

## B. 网络监听：约 45–60 秒

1. 打开 Settings > Web playback。
2. 展示 Network interface，并开启 Enable Web playback。
3. 展示 Browser address 和 Connect a device 下的配对码。
4. 在同一局域网另一台设备的浏览器打开所示地址，输入配对码。
5. 在 Mac 的 Shared folders 选择演示文件夹；浏览器打开其中的演示视频。
6. 返回 Mac 关闭服务，展示浏览器连接结束。

英文旁白：
“OpenPlayX hosts a local HTTP service for browser playback. Only folders selected by the user are shared. A browser on the same network connects using the displayed address and pairing code. Stopping the service disconnects the clients.”

## C. 本机网关：可选补充

添加受控 SMB 媒体源，打开演示视频并播放。旁白说明播放器通过绑定到 127.0.0.1 的临时 HTTP 网关读取媒体；无需展示密码或终端。

## 交付

建议文件名：OpenPlayX-macOS-1.0.0-61-entitlements-demo.mp4。
录制 A、B 即可充分展示可见功能。视频完成前，英文回复中不要声称已附视频。截图只能证明入口，不能替代扫码成功或浏览器播放成功的实测。
