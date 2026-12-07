# Winter Daydream — 회사 공유용 (company-winter-cabin)

한음이 팬 트리(`haneum-winter-cabin-git`)의 최신본을 복제해 **회사·팀장님(JD) 공유용**으로
브랜딩·문구를 정리하고 데이터·실시간 채널을 분리한 버전입니다.

- 제목: **Winter Daydream** (그대로)
- 3D 겨울 광장, 캐릭터 4종(루돌프·고양이·강아지·쥐양이), 눈사람·눈오리, 마시멜로 굽기,
  썰매, 인사·춤, 눈덩이 던지기 등 기능은 원본과 동일합니다.

## 원본과 달라진 점

| 항목 | 원본(한음이네) | 회사용 |
| --- | --- | --- |
| 상단바 브랜드 | 한음의 트리 | 윈터 데이드림 |
| 인게임 🏠 / 인트로 '마이룸 가기' | 있음 | **제거** (CSS 포함) |
| 샘플 오너먼트 메모 | 한음이·DAYDREAM 팬 문구 | 팀·연말 크리스마스 인사 8개 |
| 사슴 캐릭터 이름 | 밤비 | 루돌프 |
| '다른 밤비' / 기본 닉네임 | 밤비, '밤비 #1234' | '다른 친구', '친구 #1234' |
| 오너먼트 테이블 | `winter_tree_ornaments` | `company_tree_ornaments` |
| 눈사람·눈오리 테이블 | `winter_snow_creations` | `company_snow_creations` |
| Realtime 토픽 | `realtime:winter-tree-room` | `realtime:company-winter-plaza` |
| localStorage | `haneum_*`, `wt_*`, `wc_owner_id_v1` | `co_wc_ornaments_v1`, `co_wc_saved_ids_v1`, `co_wc_nick`, `co_wc_style`, `co_wc_music`, `co_wc_owner_id_v1` |
| 캐시 버스터 | `?v=20261208j` | `?v=20261208co1` |

Supabase 프로젝트 URL·publishable key는 원본과 같습니다. 데이터만 위 테이블로 분리되어
한음이 팬 트리와는 서로 섞이지 않습니다.

오너먼트 삭제는 원본의 `delete_ornament` RPC(한음이 테이블 전용) 대신
`DELETE /rest/v1/company_tree_ornaments?id=eq.…&pin=eq.…` 를 사용합니다.

## 배포 준비

1. Supabase SQL Editor에서 `supabase/company_tables.sql` 실행 (여러 번 실행해도 안전).
2. GitHub 계정을 `@jumpingjellys2`로 전환.
3. 정적 파일이므로 `jumpingjellys2/winter-cabin` 저장소에 그대로 푸시하면
   GitHub Pages(`https://jumpingjellys2.github.io/winter-cabin/`)로 서빙됩니다.
   `.nojekyll` 포함, 빌드 과정 없음.

## 로컬 확인

```bash
cd work/company-winter-cabin
python3 -m http.server 8899
# http://127.0.0.1:8899/index.html?skip=audio
```

테이블을 아직 만들지 않아도 404를 조용히 넘기고 기기 저장 + 샘플 메모로 동작합니다
(콘솔 오류 없음).
