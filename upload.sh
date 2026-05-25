#!/bin/bash
#
# 发版脚本：更新 podspec 版本 → 提交 → 打 tag → 推送 → 发布到 CocoaPods
#
# 环境变量（可选）：
#   PUBLISH_REMOTE=origin          Git 远程名
#   PUBLISH_BRANCH=master            Git 分支名
#   USE_TRUNK=1                      使用 pod trunk push（公有 CocoaPods）
#   PRIVATE_SPECS_REPO=XPSpecs       私有 Spec 仓库名（USE_TRUNK 未设置时）
#
set -euo pipefail

PODSPEC="XPFontSizeManage.podspec"
REMOTE="${PUBLISH_REMOTE:-origin}"
BRANCH="${PUBLISH_BRANCH:-master}"
PRIVATE_SPECS_REPO="${PRIVATE_SPECS_REPO:-XPSpecs}"

read_version() {
  grep -E 's\.version\s*=' "$PODSPEC" | head -1 | tr -cd '0-9.'
}

CURRENT_VERSION="$(read_version)"
echo "当前版本: ${CURRENT_VERSION}"

read -r -p "请输入新版本号: " NEW_VERSION
if [[ -z "${NEW_VERSION}" ]]; then
  echo "版本号不能为空"
  exit 1
fi

read -r -p "确认发布 ${NEW_VERSION}? (y/n): " CONFIRMED
if [[ "${CONFIRMED}" != "y" && "${CONFIRMED}" != "Y" ]]; then
  echo "已取消"
  exit 0
fi

LINE_NUMBER="$(grep -nE 's\.version\s*=' "$PODSPEC" | head -1 | cut -d: -f1)"
sed -i "" "${LINE_NUMBER}s/${CURRENT_VERSION}/${NEW_VERSION}/g" "$PODSPEC"

echo "已更新 ${PODSPEC}: ${CURRENT_VERSION} → ${NEW_VERSION}"

git add "$PODSPEC"
git commit -m "Release ${NEW_VERSION}"

if git rev-parse "${NEW_VERSION}" >/dev/null 2>&1; then
  git tag -d "${NEW_VERSION}" || true
  git push "${REMOTE}" ":refs/tags/${NEW_VERSION}" || true
fi

git tag "${NEW_VERSION}"
git push "${REMOTE}" "${BRANCH}"
git push "${REMOTE}" "${NEW_VERSION}"

if [[ "${USE_TRUNK:-0}" == "1" ]]; then
  echo "发布到 CocoaPods Trunk..."
  pod trunk push "$PODSPEC" --allow-warnings
else
  echo "发布到私有 Spec 仓库: ${PRIVATE_SPECS_REPO}"
  pod repo push "${PRIVATE_SPECS_REPO}" "$PODSPEC" --verbose --allow-warnings --use-libraries
fi

echo "完成: ${NEW_VERSION}"
