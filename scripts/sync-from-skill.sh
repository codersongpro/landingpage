#!/usr/bin/env bash
# 기준 저장소(codersongpro/skill)의 skills/songpro-landing 을 이 저장소로 가져온다.
# 사용: bash scripts/sync-from-skill.sh   (이 저장소 루트에서 실행)
set -euo pipefail
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
git clone --depth 1 https://github.com/codersongpro/skill "$tmp/skill" >/dev/null 2>&1
rm -rf skills/songpro-landing
cp -r "$tmp/skill/skills/songpro-landing" skills/
echo "동기화 완료: skills/songpro-landing ← codersongpro/skill@main"
git status --short skills/songpro-landing
