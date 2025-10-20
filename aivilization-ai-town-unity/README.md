# Aivilization AI 小镇（Unity）复刻脚手架

本仓库不包含上游源码，仅提供“复刻/同步”脚本与使用说明，帮助你在本地克隆并打开 Aivilization 的 AI 小镇（Unity）项目（最新版或指定版本）。

> 目标：一键克隆上游仓库到本地，并配合 Unity Hub 打开使用；后续可随时更新到最新。

## 快速开始

前置准备：
- 安装 Git（必需）
- 建议安装 Git LFS（如果上游仓库使用 LFS 存放大资源）
- 安装 Unity Hub 与兼容的 Unity 版本（推荐与上游 README 指定版本一致，优先 LTS）

一键克隆（首次）：
```
# 方式一：通过环境变量传入上游仓库地址
REPO_URL=https://github.com/<ORG>/<REPO>.git ./aivilization-ai-town-unity/scripts/setup.sh

# 方式二：直接参数传入
./aivilization-ai-town-unity/scripts/setup.sh \
  --repo https://github.com/<ORG>/<REPO>.git \
  --branch main

# 或者克隆指定版本：
./aivilization-ai-town-unity/scripts/setup.sh \
  --repo https://github.com/<ORG>/<REPO>.git \
  --tag v1.2.3
```
克隆成功后，会在 `aivilization-ai-town-unity/upstream` 生成上游 Unity 工程。

用 Unity Hub 打开：
- Unity Hub > Open > 选择 `aivilization-ai-town-unity/upstream` 目录
- 首次打开等待资源导入完成（如提示 LFS 资源缺失，请安装 Git LFS 并执行 `git lfs pull`）

## 后续更新到最新版
```
# 在任意时刻执行（默认对当前分支 fast-forward 更新）：
./aivilization-ai-town-unity/scripts/update.sh

# 切换到指定分支：
./aivilization-ai-town-unity/scripts/update.sh --branch main

# 切换/锁定到某个发布标签：
./aivilization-ai-town-unity/scripts/update.sh --tag v1.2.3
```

## 常见问题
- 没有 Git LFS：脚本会跳过 LFS 拉取，但你可能在 Unity 导入资源时缺少大文件。安装 LFS 后在上游目录执行 `git lfs pull` 即可。
- 目录已存在：`setup.sh` 默认不覆盖已存在目录，如需覆盖可添加 `--force` 参数，或使用 `update.sh`。
- Unity 版本不匹配：请参考上游仓库的 README 或 release 说明，使用对应的 Unity 版本（建议 LTS）。
- 子模块：脚本已包含 `git submodule update --init --recursive`，确保子模块正确初始化。

## 目录结构
```
/ (本仓库根目录)
├─ aivilization-ai-town-unity/
│  ├─ README.md              # 本说明文档
│  └─ scripts/
│     ├─ setup.sh            # 首次克隆上游仓库
│     └─ update.sh           # 后续同步/切换版本
└─ aivilization-ai-town-unity/upstream/   # 克隆得到的上游 Unity 工程（已在 .gitignore 忽略）
```

## 许可证与合规
- 本仓库仅包含脚本与文档，不包含上游源码；请遵循上游仓库的许可证条款。
- 如需二次分发上游源码或资源，请确认其许可是否允许，并保留相应的版权与许可证文件。
