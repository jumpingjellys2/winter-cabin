# Winter Daydream — 회사 공유용

3D 겨울 광장에서 함께 크리스마스 트리를 꾸미는 웹 페이지입니다.
정적 파일만으로 동작하며, GitHub Pages에 그대로 올리면 됩니다.

- 트리에 오너먼트(메모)를 달고, 눈사람·눈오리를 만들고, 마시멜로를 굽고,
  썰매를 타고, 인사·춤을 출 수 있어요.
- 캐릭터 4종: 루돌프 · 고양이 · 강아지 · 쥐양이
- 접속한 사람끼리 실시간으로 서로의 캐릭터·인사·춤·눈사람·트리 메모가 보입니다.
- 눈사람·눈오리는 서버에 2시간 동안 남고, 눈사람·눈오리 각각 인당 5개까지 만들 수 있습니다
  (넘으면 내가 만든 것 중 가장 오래된 하나가 먼저 사르르 녹습니다).

## 구성

```
index.html            화면 · UI · 스타일
main.js               조작, 공유 저장소, 실시간
world.js              3D 월드(광장·트리·눈사람)
characters.js         캐릭터 모델·애니메이션
three.module.min.js   three.js
bgm_minihome.mp3      배경 음악
assets/               캐릭터 선택 썸네일
supabase/company_tables.sql   서버 테이블 정의
```

## 배포

1. Supabase SQL Editor에서 `supabase/company_tables.sql` 실행 (여러 번 실행해도 안전).
2. 정적 사이트이므로 저장소에 그대로 푸시하면 GitHub Pages로 서빙됩니다.
   `.nojekyll` 포함, 빌드 과정 없음.

서버 주소·publishable key는 `main.js`의 `SB_URL` / `SB_KEY`에 있습니다.
데이터는 아래 두 테이블만 사용합니다.

- `company_tree_ornaments` — 트리에 달린 메모 (닉네임·메모·모양·색·패턴·비밀번호)
- `company_snow_creations` — 눈사람·눈오리 (2시간 유지, 인당 5개)

실시간 채널: `realtime:company-winter-plaza`

## 로컬 확인

```bash
python3 -m http.server 8899
# http://127.0.0.1:8899/index.html?skip=audio
```

테이블을 아직 만들지 않아도 404를 조용히 넘기고 이 기기 저장 + 샘플 메모로 동작합니다.

## 캐시

파일을 고쳐 올릴 때는 `index.html`의 `?v=` 값과 `main.js`의 import `?v=` 값을 함께 올려 주세요.
현재 `20261208co2`.
