# Lazycat Diun

Lazycat Diun 是将上游 [Diun](https://crazymax.dev/diun/)（Docker Image Update Notifier）适配到 Lazycat Cloud 的移植项目，提供符合平台规范的清单、配置与文档，帮助你在容器环境中自动追踪镜像更新。

## 主要功能

- **平台化封装**：内置 `lzc-manifest.yml` 与默认配置，直接生成 `.lpk` 包，便于在 Lazycat App Store 发布与升级。
- **懒猫最佳实践**：默认启用脚本通知示例、合理的扫描计划，并说明如何根据实际场景调整。
- **Dockge 集成**：默认依赖 Dockge 提供的 Docker Socket，确保与 Lazycat 微服生态无缝衔接。
- **凭据管理指引**：说明在 `/data/appvar/.../config/.docker/config.json` 挂载 Docker Registry 凭据的方式，保证安全复用。
- **双语材料**：仓库内提供中英文资料，方便不同团队协作。

## 快速开始

1. 构建或获取 `.lpk` 包，通过 Lazycat Cloud 安装。
2. 确认 [Dockge](https://github.com/lazycatapps/dockge) 已安装并运行，Diun 依赖其 Docker Socket。
3. 根据需求修改 `/data/appvar/cloud.lazycat.app.liu.diun/config/config.yaml`，调整扫描周期、通知方式等参数。
4. 在 `/data/appvar/cloud.lazycat.app.liu.diun/config/.docker/config.json` 按 Docker 标准格式添加私有仓库凭据。
5. 从懒猫控制台重启 Diun 微服，并为观测容器添加 `diun.enable=true` 标签。

更多通知渠道（脚本、SMTP、Slack、Webhook、Gotify 等）可参考上游文档：[Notifications](https://crazymax.dev/diun)。

## 致谢

- 感谢 [CrazyMax](https://github.com/crazy-max) 以及所有 Diun 贡献者。
- 感谢 Lazycat 社区提供的打包工具、发布规范与文档模板。

## 版权说明

本项目采用 MIT 许可证发布，详情请参阅 [LICENSE](./LICENSE)。

## 相关链接

- Lazycat App Store：即将上线
- 上游项目：https://github.com/crazy-max/diun
- Lazycat 开发者文档：https://lazycatapps.github.io/
