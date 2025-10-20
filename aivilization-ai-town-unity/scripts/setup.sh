#!/usr/bin/env bash
set -euo pipefail

# Aivilization AI Town (Unity) replicator
# This repository does not vendor upstream code. This script clones the upstream Unity project locally.

# Defaults
DEFAULT_DIR="aivilization-ai-town-unity/upstream"
REPO_URL="${REPO_URL:-}"
BRANCH=""
TAG=""
DIR="$DEFAULT_DIR"
FORCE=0
USE_LFS=1

print_help() {
  cat <<'EOF'
用法:
  scripts/setup.sh --repo <上游Git仓库URL> [--branch <分支>] [--tag <版本标签>] [--dir <目标目录>] [--no-lfs] [--force]

说明:
  - 本脚本用于本地克隆 Aivilization 的 AI 小镇（Unity）最新源码或指定版本。
  - 本仓库不包含上游源码，仅提供复刻/同步脚本与说明。

参数:
  --repo <url>    必填。Aivilization AI Town Unity 项目 Git 仓库地址（例如：https://github.com/<org>/<repo>.git）
  --branch <name> 可选。克隆后检出到指定分支（默认上游默认分支）
  --tag <tag>     可选。检出到指定 tag（优先级高于 --branch）
  --dir <path>    可选。克隆目标目录（默认 aivilization-ai-town-unity/upstream）
  --no-lfs        可选。禁用 Git LFS 拉取
  --force         可选。如目标目录已存在，强制删除后重建

环境变量:
  REPO_URL        等价于 --repo 指定；如既设环境变量又传参，以传参为准

示例:
  REPO_URL=https://github.com/ORG/REPO.git ./scripts/setup.sh
  ./scripts/setup.sh --repo https://github.com/ORG/REPO.git --tag v1.2.3
  ./scripts/setup.sh --repo https://github.com/ORG/REPO.git --branch main --dir aivilization-ai-town-unity/upstream
EOF
}

# 解析参数
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      print_help; exit 0;;
    --repo)
      REPO_URL="$2"; shift 2;;
    --branch)
      BRANCH="$2"; shift 2;;
    --tag)
      TAG="$2"; shift 2;;
    --dir)
      DIR="$2"; shift 2;;
    --no-lfs)
      USE_LFS=0; shift;;
    --force)
      FORCE=1; shift;;
    *)
      echo "未知参数: $1" >&2; print_help; exit 1;;
  esac
done

if [[ -z "${REPO_URL}" ]]; then
  echo "错误: 必须通过 --repo 或 REPO_URL 指定上游 Git 仓库地址。" >&2
  echo "示例: ./scripts/setup.sh --repo https://github.com/ORG/REPO.git --branch main" >&2
  exit 2
fi

# 依赖检查
if ! command -v git >/dev/null 2>&1; then
  echo "错误: 未安装 git。请先安装 Git 再重试。" >&2
  exit 3
fi

if [[ ${USE_LFS} -eq 1 ]]; then
  if ! command -v git >/dev/null 2>&1 || ! git lfs version >/dev/null 2>&1; then
    echo "警告: 未检测到 Git LFS，将跳过大文件拉取。可安装后在上游目录执行: git lfs pull" >&2
    USE_LFS=0
  fi
fi

# 目标目录处理
if [[ -e "${DIR}" ]]; then
  if [[ ${FORCE} -eq 1 ]]; then
    echo "--force 指定，正在删除已存在目录: ${DIR}"
    rm -rf "${DIR}"
  else
    echo "错误: 目标目录已存在: ${DIR}。如需覆盖请添加 --force，或改用 scripts/update.sh 同步。" >&2
    exit 4
  fi
fi

mkdir -p "$(dirname "${DIR}")"

# 克隆
set -x
git clone --recursive "${REPO_URL}" "${DIR}"
set +x

# 检出到指定 tag 或分支
if [[ -n "${TAG}" ]]; then
  (cd "${DIR}" && git fetch --tags && git checkout -q "${TAG}")
elif [[ -n "${BRANCH}" ]]; then
  (cd "${DIR}" && git checkout -q "${BRANCH}" && git pull -q --ff-only)
fi

# LFS 与子模块
if [[ ${USE_LFS} -eq 1 ]]; then
  (cd "${DIR}" && git lfs install && git lfs pull || true)
fi
(cd "${DIR}" && git submodule update --init --recursive || true)

cat <<'NEXT'

完成。
下一步:
  1) 使用 Unity Hub 选择并打开目录: aivilization-ai-town-unity/upstream
  2) 等待 Unity 导入资源完成，如缺少 LFS 请先安装 Git LFS 并执行:
       cd aivilization-ai-town-unity/upstream && git lfs pull
  3) 根据上游 README 的要求配置 Unity 版本（推荐使用对应 LTS 版本）

同步更新（后续）:
  使用 scripts/update.sh --dir aivilization-ai-town-unity/upstream
NEXT
