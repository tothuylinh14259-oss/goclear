#!/usr/bin/env bash
set -euo pipefail

# Update the cloned upstream Aivilization AI Town (Unity) project

DIR="aivilization-ai-town-unity/upstream"
USE_LFS=1
CHECKOUT_TAG=""
CHECKOUT_BRANCH=""

print_help() {
  cat <<'EOF'
用法:
  scripts/update.sh [--dir <路径>] [--tag <版本标签>] [--branch <分支>] [--no-lfs]

说明:
  - 在已克隆的上游 Unity 工程目录内执行拉取/快进更新。
  - 如指定 --tag，将检出到该 tag；否则对当前分支执行 fast-forward 更新。

参数:
  --dir <path>    可选。上游工程所在目录，默认 aivilization-ai-town-unity/upstream
  --tag <tag>     可选。检出到指定 tag（将分离 HEAD）
  --branch <name> 可选。切换并更新到指定分支
  --no-lfs        可选。跳过 Git LFS 拉取

示例:
  ./scripts/update.sh
  ./scripts/update.sh --dir aivilization-ai-town-unity/upstream --branch main
  ./scripts/update.sh --tag v1.2.3
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      print_help; exit 0;;
    --dir)
      DIR="$2"; shift 2;;
    --tag)
      CHECKOUT_TAG="$2"; shift 2;;
    --branch)
      CHECKOUT_BRANCH="$2"; shift 2;;
    --no-lfs)
      USE_LFS=0; shift;;
    *)
      echo "未知参数: $1" >&2; print_help; exit 1;;
  esac
done

if [[ ! -d "${DIR}" ]] || [[ ! -d "${DIR}/.git" ]]; then
  echo "错误: 未找到 Git 仓库目录: ${DIR}。请先运行 scripts/setup.sh 完成克隆。" >&2
  exit 2
fi

set -x
git -C "${DIR}" fetch --all --tags
set +x

if [[ -n "${CHECKOUT_TAG}" ]]; then
  (cd "${DIR}" && git checkout -q "${CHECKOUT_TAG}")
elif [[ -n "${CHECKOUT_BRANCH}" ]]; then
  (cd "${DIR}" && git checkout -q "${CHECKOUT_BRANCH}" && git pull -q --ff-only)
else
  # Fast-forward current branch
  CURRENT_BRANCH=$(git -C "${DIR}" rev-parse --abbrev-ref HEAD || echo "")
  if [[ -n "${CURRENT_BRANCH}" && "${CURRENT_BRANCH}" != "HEAD" ]]; then
    (cd "${DIR}" && git pull -q --ff-only)
  else
    echo "当前为分离 HEAD 状态，未指定 --branch 或 --tag，将仅更新远程引用。" >&2
  fi
fi

(cd "${DIR}" && git submodule update --init --recursive || true)

if [[ ${USE_LFS} -eq 1 ]]; then
  if git lfs version >/dev/null 2>&1; then
    (cd "${DIR}" && git lfs pull || true)
  else
    echo "提示: 未安装 Git LFS，跳过大文件同步。" >&2
  fi
fi

echo "更新完成: ${DIR}"
