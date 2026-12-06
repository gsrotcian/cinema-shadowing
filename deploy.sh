#!/usr/bin/env bash
# 시네마 쉐도잉 웹앱 → GitHub Pages 배포 마무리 스크립트
# 저장소(gsrotcian/cinema-shadowing)가 존재하는 상태에서만 동작합니다.
# 사용: bash work/cinema-shadowing-repo/deploy.sh
set -uo pipefail

REPO="gsrotcian/cinema-shadowing"
URL="https://gsrotcian.github.io/cinema-shadowing/"
cd "$(dirname "$0")" || exit 1

echo "== 1) 저장소 확인 =="
if ! gh api "repos/$REPO" >/dev/null 2>&1; then
  echo "REPO_MISSING: $REPO 가 없습니다. 먼저 저장소를 만들어야 합니다."
  exit 2
fi
gh api "repos/$REPO" --jq '{full_name, visibility: .visibility, default_branch, html_url}'

echo "== 2) 푸시 =="
git push -u origin main || { echo "PUSH_FAILED"; exit 3; }

echo "== 3) GitHub Pages 활성화 =="
PAGES_STATE=$(gh api "repos/$REPO/pages" --jq '.status // .build_type' 2>/dev/null)
if [ -z "$PAGES_STATE" ]; then
  printf '%s' '{"source":{"branch":"main","path":"/"}}' | gh api -X POST "repos/$REPO/pages" --input - 2>&1 | head -20
else
  echo "이미 설정됨: $PAGES_STATE"
fi

echo "== 4) 빌드 확인 =="
for i in $(seq 1 30); do
  STATUS=$(gh api "repos/$REPO/pages/builds/latest" --jq '.status' 2>/dev/null)
  echo "  build status: ${STATUS:-none}"
  [ "$STATUS" = "built" ] && break
  sleep 6
done

echo "== 5) 실제 URL 검증 =="
for i in $(seq 1 20); do
  CODE=$(curl -sS -o /tmp/cinema-shadowing-page.html -w '%{http_code}' "$URL" 2>/dev/null)
  echo "  HTTP $CODE ($i)"
  if [ "$CODE" = "200" ] && grep -q "시네마 쉐도잉" /tmp/cinema-shadowing-page.html; then
    echo "OK: $URL 200 OK, '시네마 쉐도잉' 확인"
    grep -o "<title>[^<]*</title>" /tmp/cinema-shadowing-page.html
    exit 0
  fi
  sleep 10
done
echo "VERIFY_FAILED: $URL"
exit 4
