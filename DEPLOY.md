# 배포 정보

- 서비스 주소: <https://gsrotcian.github.io/cinema-shadowing/>
- 게시 방식: GitHub Pages — **`gh-pages` 브랜치 루트(`/`)** 를 그대로 게시 (`build_type: legacy`)
- 저장소: <https://github.com/gsrotcian/cinema-shadowing> (public), 기본 브랜치 `main`

## 업데이트 방법

`main` 은 원본 관리용, `gh-pages` 는 실제 게시용입니다. 둘은 같은 내용으로 맞춰 둡니다.
`main` 을 수정한 뒤 아래처럼 함께 올리면 1분 안에 사이트가 새로 빌드됩니다.

```bash
git add -A && git commit -m "설명"
git push origin main
git push origin main:gh-pages
```

> 참고: GitHub Pages 의 게시 브랜치를 `main` (root) 로 바꾸고 싶다면
> 저장소 **Settings → Pages → Build and deployment → Source: Deploy from a branch → main / (root) → Save**
> 에서 바꿀 수 있습니다. 그 뒤로는 `main` 푸시만으로 게시됩니다.
> (Pickle 연결에는 Pages 설정 변경 권한이 없어 자동으로 바꿀 수 없었습니다.)
