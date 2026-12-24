-- 2026-12-25 KST. Historical archive, manual review with 자이스토리 and 마더텅.
-- Calendar year and month identify the actual sitting. PDF page numbers start at 1.
-- Published rates are evidence only. No estimated rate or transferred sample is stored.
-- The publisher's stars, tier names and selected lectures are editorial evidence together
-- with the solution steps. They do not encode thresholds. Cross-track copies were
-- compared separately. Exclude contradictory grades and all prior decisions.
-- 마더텅 강의 목록 https://www.toptutor.co.kr/pds/free_learning.jsp?id=3909
-- 마더텅 별점 안내 https://www.toptutor.co.kr/pds/qna_book_read.jsp?id=6413&page=337&type=
begin;

create temp table archive_publisher_review on commit drop as
with items(session_id, year, month, grade, provider, section, number, copies, level, source_url) as (values
  -- 2020 수능대비 마더텅 수능기출문제집 미적분Ⅰ, PDF p.24, 075, 해설 PDF p.48 43%
  -- 등비수열의 첫항이 0인 경우와 공비의 경계값을 함께 점검
  ('566389c29b8608325ac595ee2fdfb868'::uuid, 2010, 4, '고3', 'education', 'math-b', 19, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/317824c82d05ac9fc70059ee5af3abd0.pdf#page=24'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.18, 046, 해설 PDF p.46 76%
  -- 두 인형에 옷을 배정하고 서로 다른 색을 지정
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 14, 2, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=18'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.27, 080, 해설 PDF p.59 18%
  -- 각 원소의 소속을 세 가지로 나눠 서로소인 두 부분집합의 순서쌍을 계산
  ('8e37ac53168fa8241f1369f74a8bd393'::uuid, 2004, 11, '고3', 'kice', 'math-a-discrete', 28, 1, 'killer',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=27'),
  -- 2021 수능대비 마더텅 수능기출문제집 수학Ⅰ, PDF p.20, 073, 해설 PDF p.49 74%
  -- 수온과 중량을 대입한 뒤 두 식의 비를 소인수의 거듭제곱으로 정리
  -- 자이스토리 고난도 1등급 A05 해설 57% https://www.book-sk.co.kr/upload/goods/appendImg/202101261105150002HZ.jpg
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 10, 2, 'semi',
   'https://www.toptutor.co.kr/data/file/f172c15c85ce1627c9984f845144507a.pdf#page=20'),
  -- 2021 수능대비 마더텅 수능기출문제집 미적분, PDF p.16, 056, 해설 PDF p.46 51%
  -- 절댓값이 1인 경계에서 곱함수가 연속이 되는 조건을 적용
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 6, 2, 'semi',
   'https://www.toptutor.co.kr/data/file/6140fbc5fd4d7f8aff423ec7f36f097a.pdf#page=16'),
  -- 2022 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.16, 040, 해설 PDF p.44 58%
  -- 0을 쓰지 않을 때와 한 번 쓸 때로 구분해 자릿수 합을 계산
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-b', 30, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/e1a341d01038735ddf3198c667b73307.pdf#page=16'),
  -- 2022 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.20, 060, 해설 PDF p.51 35%
  -- 세 과목의 선후 관계를 동시에 만족하는 제출 순서를 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 30, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/e1a341d01038735ddf3198c667b73307.pdf#page=20'),
  -- 2022 마더텅 전국연합 학력평가 기출문제집 고1 수학(하), PDF p.23, 159, 해설 PDF p.57 64%
  -- 두 원소의 곱이 완전제곱수가 되는 짝을 분류
  ('d704cb94248c93b28b09ac107bda9b49'::uuid, 2010, 6, '고1', 'education', 'math', 19, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/159cb9467d27aeb2c35284f3c8d44ce0.pdf#page=23'),
  -- 2023 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.25, 086, 해설 PDF p.54 75%
  -- 분모를 유리화하고 분자의 공통인수를 약분
  ('efc89533bbd9c050575ab263aea2edd7'::uuid, 2009, 7, '고3', 'education', 'math-a', 18, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/ff43afc8c64736ff5e7944daf43063e9.pdf#page=25'),
  -- 2025 마더텅 수능기출문제집 미적분, PDF p.20, 075, 해설 PDF p.51 46%
  -- 두 곱함수의 불연속점을 각각 찾아 이차함수의 근을 결정
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 23, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/544477e1f128485ba2172627bdadbe64.pdf#page=20'),
  -- 2025 마더텅 전국연합 학력평가 기출문제집 고1 공통수학2, PDF p.18, 071, 해설 PDF p.49 74%
  -- 두 교점과 무게중심의 좌표 관계로 직선의 절편을 결정
  ('0ed46938f3afc787be6752a980b6ff53'::uuid, 2010, 3, '고2', 'education', 'math-a', 8, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/58536c27f6f703f81a53cd497b98cf81.pdf#page=18'),
  -- 2020 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.28, 081, 해설 PDF p.55 73%
  -- 여집합과 서로소인 조건을 포함관계로 바꾸어 세 명제를 검증
  ('d2d9add40b44338f006c4936cb529403'::uuid, 2009, 11, '고1', 'education', 'math', 13, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=28'),
  -- 2025 마더텅 전국연합 학력평가 기출문제집 고1 공통수학2, PDF p.16, 067, 해설 PDF p.47 31%
  -- 세 내분점의 좌표로 꼭짓점의 좌표 합을 구해 무게중심을 복원
  ('a9d57a11e80a554b59c8e6f84315baca'::uuid, 2010, 9, '고1', 'education', 'math', 28, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/58536c27f6f703f81a53cd497b98cf81.pdf#page=16'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.21, 057, 해설 PDF p.50 55%
  -- 세 인접 금지 조건에 포함배제를 적용
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a-discrete', 29, 2, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=21'),
  -- 2027 수능 대비 자이스토리 고3 기하, PDF p.18, 1회 03, PDF p.26 해설 71%
  -- 타원에 그은 두 접선의 기울기로 원에서 호의 길이를 구함
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a', 5, 2, 'semi',
   'https://cdn.book-sk.co.kr/upload/goods/pdf/202512181655570019QU.pdf#page=18'),
  -- 2025 수능 대비 자이스토리 고3 수학Ⅱ, PDF p.17, A195 2등급 대비, PDF p.29 해설 29%
  -- 소수의 개수와 분기 기준을 함께 점검해 8에서 좌우 극한을 비교
  -- 마더텅 193 https://www.toptutor.co.kr/data/file/0104b5351fddc126b8abf6dcc25a2398.pdf#page=24
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 24, 1, 'advanced',
   'https://cdn.book-sk.co.kr/upload/goods/pdf/202312051625100016EG.pdf#page=17'),
  -- 2025 수능 대비 자이스토리 고3 수학Ⅱ, PDF p.22, 1회 10, 별 2개. 배점 표기는 달라 풀이 조건과 식을 별도 대조
  -- 무한대에서 차수와 최고차항을 결정하고 원점의 미분계수 조건으로 나머지 계수를 결정
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 23, 1, 'semi',
   'https://cdn.book-sk.co.kr/upload/goods/pdf/202312051625100016EG.pdf#page=22'),
  -- 2025 수능 대비 자이스토리 고3 수학Ⅱ, PDF p.22, 1회 11, 2등급 대비
  -- 절댓값 함수의 미분 불가능점 수가 바뀌는 높이에서 사차함수의 극값과 중근을 역추적
  -- 마더텅 최고난도 문제 https://www.youtube.com/watch?v=o0_uwmV3A74&list=PLtGvparHxHNunLLBNRWGLaTEdLa3SJcXa
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a', 24, 2, 'advanced',
   'https://cdn.book-sk.co.kr/upload/goods/pdf/202312051625100016EG.pdf#page=22'),
  -- 2020 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.12, 015, 별 2개
  -- 두 원소의 곱이 6의 배수가 되지 않도록 2와 3의 배수를 구분해 최대 크기를 계산
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'humanities', 29, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=12'),
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'arts', 29, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=12'),
  -- 2020 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.12, 016, 별 2개
  -- 거듭제곱의 일의 자리 주기를 찾아 세 가지 집합 관계를 판단
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 12, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=12'),
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 12, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=12'),
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'arts', 12, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=12'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.17, 042, 별 3개
  -- 합이 9인 네 쌍에서 하나씩 고르고 홀수인 일의 자리와 나머지 자리의 배치를 구분
  ('566389c29b8608325ac595ee2fdfb868'::uuid, 2010, 4, '고3', 'education', 'math-a-discrete', 29, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=17'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.24, 064, 별 2개
  -- 영역별 색 배치에서 정사각형의 회전으로 일치하는 경우를 제거
  ('942300b9935abb7fce5dc1c7a9560364'::uuid, 2008, 4, '고3', 'education', 'math-a-discrete', 28, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=24'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.30, 089, 별 2개
  -- 1과 2가 빠지는 두 경우의 중복을 포함배제로 조정
  -- 자이스토리 확률과 통계 1회 03 해설 77% https://cdn.book-sk.co.kr/upload/goods/pdf/2023121218052500128R.pdf#page=41
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 14, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=30'),
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 14, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=30'),
  -- 2020 마더텅 전국연합 학력평가 기출문제집 고2 수학Ⅱ, PDF p.30, 151, 별 3개
  -- 역수 대입 후 극한으로 다항식의 차수와 계수를 제한하고 인수 조건을 결합
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 19, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/f4f1fbadf030ea76a393efb81c769c35.pdf#page=30'),
  -- 2021 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.29, 015, 별 2개
  -- 같은 색의 구슬은 구별하지 않고 두 색의 중복조합을 독립적으로 계산
  ('e4ffe51da2157229be72ae8e6d653ab1'::uuid, 2010, 7, '고3', 'education', 'math-a-discrete', 26, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/9380f69e54b96f419034ff3d38cb52fd.pdf#page=29'),
  -- 2021 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.30, 020, 별 2개
  -- 포트의 필수 간격을 먼저 배정한 후 빈자리 분배를 계산
  ('ae681cfe82a697d7f3b0be8babb0086e'::uuid, 2006, 6, '고3', 'kice', 'math-a-discrete', 30, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/9380f69e54b96f419034ff3d38cb52fd.pdf#page=30'),
  -- 2021 수능대비 마더텅 수능기출문제집 미적분, PDF p.23, 086, 별 2개
  -- 수열의 극한 법칙을 적용하고 곱의 수렴에서 역이 성립하지 않는 반례를 확인
  ('566389c29b8608325ac595ee2fdfb868'::uuid, 2010, 4, '고3', 'education', 'math-b', 12, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/6140fbc5fd4d7f8aff423ec7f36f097a.pdf#page=23'),
  -- 2022 수능대비 마더텅 수능기출문제집 미적분, PDF p.28, 109, 별 3개
  -- 지수와 로그 그래프 사이 네 번의 이동을 점화식으로 바꾸고 극한을 계산
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 17, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/f30484b6d3dda41e9bbbbc709ca69da1.pdf#page=28'),
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 17, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/f30484b6d3dda41e9bbbbc709ca69da1.pdf#page=28'),
  -- 2023 마더텅 전국연합 학력평가 기출문제집 고1 수학(하), PDF p.27, 175, 별 2개
  -- 세 집합에서 삼중 교집합을 고정하고 나머지 겹침의 최댓값을 구함
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 28, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/09a51fef3b1a0c725a2a4af932c25bd9.pdf#page=27'),
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 28, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/09a51fef3b1a0c725a2a4af932c25bd9.pdf#page=27'),
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'arts', 28, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/09a51fef3b1a0c725a2a4af932c25bd9.pdf#page=27'),
  -- 2026 마더텅 수능기출문제집 미적분, PDF p.20, 079, 별 2개
  -- 세 종류의 수열에 부분합의 산술평균을 적용해 수렴 여부를 비교
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'humanities', 7, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/8cfa2ad868609c656ed2c4a180f81ed8.pdf#page=20'),
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'natural', 7, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/8cfa2ad868609c656ed2c4a180f81ed8.pdf#page=20'),
  -- 2019 마더텅 전국연합 학력평가 기출문제집 고1 수학(하), PDF p.20, 045, 별 2개
  -- 서로소 조건을 소인수로 나타내 집합의 일치와 교집합을 판별
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'humanities', 8, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=20'),
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'arts', 8, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=20'),
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'natural', 8, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=20'),
  -- 2019 마더텅 전국연합 학력평가 기출문제집 고1 수학(하), PDF p.25, 066, 별 2개
  -- 벤 다이어그램에서 공통 부분을 제외하는 차집합 표현을 구별
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'arts', 6, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=25'),
  -- 2019 마더텅 전국연합 학력평가 기출문제집 고1 수학(하), PDF p.26, 069, 별 2개
  -- 두 갈래 검문 경로의 합집합과 필수 통과 지점의 교집합을 결합
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 22, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=26'),
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'natural', 22, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=26'),
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'arts', 22, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/a4436bc7ac2ffbe0ca9ca4291fa1118a.pdf#page=26'),
  -- 2020 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.22, 057, 별 2개
  -- 대칭차의 최소 원소가 속한 집합을 쌍별로 비교해 순서를 결정
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 16, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=22'),
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'arts', 16, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=22'),
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'natural', 16, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=22'),
  -- 2020 수능대비 마더텅 수능기출문제집 수학Ⅱ, PDF p.22, 058, 별 2개
  -- 연산 트리의 위아래에서 합집합과 교집합 조건을 동시에 적용
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'humanities', 10, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=22'),
  ('3372274ef39545d3b98d32cccbf725d3'::uuid, 1998, 11, '고3', 'kice', 'natural', 10, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/94c6f6f403c673375d1fecd131f79e49.pdf#page=22'),
  -- 2020 수능대비 마더텅 수능기출문제집 기하와 벡터, PDF p.26, 055, 별 2개
  -- 타원과 동심원의 교점이 네 개가 되도록 두 반축 사이로 반지름을 제한
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'natural', 20, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/743ee268f0ba5b6cc9d0490178f2f6b4.pdf#page=26'),
  -- 2020 수능대비 마더텅 수능기출문제집 기하와 벡터, PDF p.28, 061, 별 2개
  -- 초점을 공유하는 두 타원의 거리 합에서 공통 거리를 소거
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 19, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/743ee268f0ba5b6cc9d0490178f2f6b4.pdf#page=28'),
  -- 2020 수능대비 마더텅 수능기출문제집 기하와 벡터, PDF p.30, 065, 별 2개
  -- 내접과 외접 조건으로 초점까지의 거리 합을 구하고 타원의 두 반축을 계산
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'natural', 29, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/743ee268f0ba5b6cc9d0490178f2f6b4.pdf#page=30'),
  -- 2020 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.18, 043, 별 2개
  -- 두 고정 칸을 빼고 행과 열 및 대각선 제약을 만족하는 배치를 세어 확률을 계산
  ('942300b9935abb7fce5dc1c7a9560364'::uuid, 2008, 4, '고3', 'education', 'math-a-discrete', 30, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/7f408e15b30873368d4d1ca960e2e43d.pdf#page=18'),
  -- 2027 마더텅 전국연합 학력평가 기출문제집 고1 공통수학2, PDF p.28, 09, 별 3개
  -- 세 지점에서 등거리인 점을 두 수직이등분선의 교점으로 정하고 거리를 계산
  ('0ed46938f3afc787be6752a980b6ff53'::uuid, 2010, 3, '고2', 'education', 'math-a', 20, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/e2b45fa780a8ee04d62a543f528c091c.pdf#page=28'),
  -- 마더텅 수능기출문제집 2019 수능대비 수학Ⅱ, PDF p.9, 023, 출제난도 중
  -- 교집합의 두 원소가 어느 식에서 나오는지 분리하고 이차식의 범위로 해를 선별
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 19, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/c8b5ea9d4be5e00825d7bdb6b2753084.pdf#page=9'),
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'arts', 19, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/c8b5ea9d4be5e00825d7bdb6b2753084.pdf#page=9'),
  -- 마더텅 수능기출문제집 2019 수능대비 확률과 통계, PDF p.5, 010, 출제난도 중, 해설 PDF p.15
  -- HT를 두 묶음으로 처리하고 추가 HT가 생기는 배열을 제외
  ('87fa9e1f34f70d1d041358d90178e008'::uuid, 2007, 4, '고3', 'education', 'math-a-discrete', 29, 1, 'semi',
   'https://www.toptutor.co.kr/data/file/1f7505dda332623b74bafad22d65311c.pdf#page=5'),
  -- 2021 수능대비 마더텅 수능기출문제집 확률과 통계, PDF p.23, 069, 나형. PDF p.57 나형 해설 15%. 가형은 동일 문항 풀이 검토
  -- 나형 25번과 원문 및 조건이 같음. 네 번의 격자 점프에서 가로 이동을 고정하고 세로 이동이 상쇄되는 경우를 모두 분류
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 25, 1, 'killer',
   'https://www.toptutor.co.kr/data/file/9380f69e54b96f419034ff3d38cb52fd.pdf#page=23'),
  -- 2025 마더텅 수능기출문제집 미적분, PDF p.26, 170, 가형. PDF p.52 가형 해설 31%. 나형은 동일 문항 풀이 검토
  -- 가형 17번과 원문 및 보기가 같음. 접하는 원의 닮음비로 색칠한 영역의 넓이 합과 극한을 계산
  -- 자이스토리 미적분 A88 해설 42% https://cdn.book-sk.co.kr/upload/goods/pdf/20231108161513000K2B.pdf#page=19
  ('566389c29b8608325ac595ee2fdfb868'::uuid, 2010, 4, '고3', 'education', 'math-b', 17, 1, 'advanced',
   'https://www.toptutor.co.kr/data/file/544477e1f128485ba2172627bdadbe64.pdf#page=26'),
  -- 2027 마더텅 수능기출문제집 미적분, 최고난도 문제 (Ⅱ-2. 삼각함수의 덧셈정리), 2007년 4월학평 가형 미적 30번
  -- 기울기를 탄젠트로 바꾸고 차각 공식에서 얻은 정수 방정식을 인수분해해 해를 선별
  ('87fa9e1f34f70d1d041358d90178e008'::uuid, 2007, 4, '고3', 'education', 'math-a-integral', 30, 1, 'advanced',
   'https://www.youtube.com/watch?v=TVhwfzVgfLI&list=PLtGvparHxHNthYlk1zwbEwG-CAvQHZPNb'),
  -- 2027 마더텅 수능기출문제집 미적분, 최고난도 문제 (Ⅱ-4. 여러 가지 미분법), 2009년 7월학평 가형 미적 30번
  -- 날개 끝의 높이와 수직 속도를 회전각과 각속도로 나타내 주기를 역산
  ('efc89533bbd9c050575ab263aea2edd7'::uuid, 2009, 7, '고3', 'education', 'math-a-integral', 30, 1, 'advanced',
   'https://www.youtube.com/watch?v=HCL2XuFsGZw&list=PLtGvparHxHNsRakn8zuQibZ5rd04VsYM7'),
  -- 2027 마더텅 수능기출문제집 확률과 통계, 최고난도 문제 (Ⅱ-1. 여러 가지 확률), 2003학년도 9월모평 인문계 15번
  -- 두 학생의 스위치 집합이 겹치는 크기에 따라 켜진 전구 수와 확률을 비교
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 15, 1, 'advanced',
   'https://www.youtube.com/watch?v=nFksW57psjU&list=PLtGvparHxHNvQzYpbG-JTbvh16fBMW2aj'),
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'natural', 15, 1, 'advanced',
   'https://www.youtube.com/watch?v=nFksW57psjU&list=PLtGvparHxHNvQzYpbG-JTbvh16fBMW2aj'),
  -- 2027 마더텅 수능기출문제집 확률과 통계, 최고난도 문제 (Ⅱ-1. 여러 가지 확률), 2009년 7월학평 가형 25번
  -- 같은 시험 나형 25번과 원문 및 기존 분류를 대조. 열별 가중치를 해석하고 첫 열에서 켜진 전구 수의 홀짝으로 여사건을 구성
  ('efc89533bbd9c050575ab263aea2edd7'::uuid, 2009, 7, '고3', 'education', 'math-a', 25, 1, 'killer',
   'https://www.youtube.com/watch?v=HcGqQ5LQmJQ&list=PLtGvparHxHNvQzYpbG-JTbvh16fBMW2aj'),
  -- 2027 마더텅 수능기출문제집 확률과 통계, 최고난도 문제 (Ⅲ-1. 이산확률분포), 2010학년도 9월모평 나형 16번
  -- 첫 시행의 예외와 뒷면 직후의 앞면을 함께 고려하여 표시가 두 번 생기는 배열을 분류
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 16, 1, 'advanced',
   'https://www.youtube.com/watch?v=x4JJRSYTkmQ&list=PLtGvparHxHNsJLLye6hBIvotmSBE0z5en'),
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 16, 1, 'advanced',
   'https://www.youtube.com/watch?v=x4JJRSYTkmQ&list=PLtGvparHxHNsJLLye6hBIvotmSBE0z5en'),
  -- 2027 마더텅 수능기출문제집 확률과 통계, 최고난도 문제 (Ⅲ-1. 이산확률분포), 2007학년도 수능 가형 확통 30번
  -- 이항분포의 분산 조건에서 허용되는 해를 선택하고 검사와 수리의 기대비용을 비교
  ('57e5c52b3e1663b72a3465e875a197ce'::uuid, 2006, 11, '고3', 'kice', 'math-a-probability', 30, 1, 'advanced',
   'https://www.youtube.com/watch?v=c6MVZtd2oVc&list=PLtGvparHxHNsJLLye6hBIvotmSBE0z5en'),
  -- 2027 마더텅 수능기출문제집 수학Ⅰ, 최고난도 문제 (Ⅱ-1. 삼각함수), 2010년 6월학평 30번(고1)
  -- 회전 주기가 다른 두 반지름이 지나간 영역을 시간별로 나누고 통과 횟수의 홀짝으로 넓이를 합산
  ('d704cb94248c93b28b09ac107bda9b49'::uuid, 2010, 6, '고1', 'education', 'math', 30, 1, 'killer',
   'https://www.youtube.com/watch?v=dRfevLTvko0&list=PLtGvparHxHNup6ionZcZZ1Hhu2YgoROa5'),
  -- 2027 마더텅 수능기출문제집 수학Ⅰ, 최고난도 문제 (Ⅱ-1. 삼각함수), 2010년 3월학평 21번(고2)
  -- 접선과 연장선의 교점을 이용하여 삼각형과 부채꼴의 넓이 차를 계산
  ('0ed46938f3afc787be6752a980b6ff53'::uuid, 2010, 3, '고2', 'education', 'math-a', 21, 1, 'advanced',
   'https://www.youtube.com/watch?v=t2A6PPdmNME&list=PLtGvparHxHNup6ionZcZZ1Hhu2YgoROa5'),
  -- 2027 마더텅 수능기출문제집 수학Ⅰ, 최고난도 문제 (Ⅲ-1. 등차수열과 등비수열), 2004학년도 수능 인문계 19번
  -- 누적평균이 이루는 등차수열에서 이웃한 두 부분합의 차로 마지막 항을 복원
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 19, 1, 'semi',
   'https://www.youtube.com/watch?v=wcKu3K3OKn8&list=PLtGvparHxHNtUXyw_lKCF0bBtacdgjRTz'),
  -- 2027 마더텅 수능기출문제집 수학Ⅰ, 최고난도 문제 (Ⅲ-1. 등차수열과 등비수열), 2010학년도 9월모평 나형 22번
  -- 각 항에서 3의 지수를 추출해 3의 배수와 9의 배수에 해당하는 증가량을 합산
  -- 아래 계열은 별도 원문에서 조건과 보기가 일치함을 확인해 같은 풀이 기준을 적용
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 22, 1, 'advanced',
   'https://www.youtube.com/watch?v=MJEsfr4sv1s&list=PLtGvparHxHNtUXyw_lKCF0bBtacdgjRTz'),
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 22, 1, 'advanced',
   'https://www.youtube.com/watch?v=MJEsfr4sv1s&list=PLtGvparHxHNtUXyw_lKCF0bBtacdgjRTz'),
  -- 2025 마더텅 수능기출문제집 수학Ⅰ, 최고난도 문제 (Ⅲ-1. 등차수열과 등비수열), 2001학년도 수능 인문계 24번
  -- 석유 소비 누적량의 배증 조건을 등비수열의 합으로 표현하고 로그로 기간을 역산
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 24, 1, 'advanced',
   'https://www.youtube.com/watch?v=GKNtoTQC1y4&list=PLtGvparHxHNtLPLiiyxNsiN1btrgAp2iJ'),
  -- 2024 수능대비 마더텅 수능기출문제집 미적분, 최고난도 문제 (Ⅱ-3. 삼각함수의 미분), 2010학년도 9월모평 가형 미적 30번
  -- 타원과 두 원의 교점 및 수선의 발을 각으로 표현한 뒤 두 삼각형 넓이 비의 극한을 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a-integral', 30, 1, 'killer',
   'https://www.youtube.com/watch?v=Vk11c6mcqHs&list=PLtGvparHxHNuJCA0YYfzC5RQDMXn9oA1D')
)
select p.id as problem_id, q.session_id, q.section, q.question_no, q.variant,
       items.copies, items.level, items.source_url
from items
join public.exam_sessions s on (s.id, s.calendar_year, s.month, s.grade, s.provider)
  = (items.session_id, items.year, items.month, items.grade, items.provider)
join public.exam_questions q on (q.session_id, q.section, q.question_no)
  = (s.id, items.section, items.number)
join public.problems p on p.exam_question_id = q.id and p.public and not p.withdrawn;

alter table archive_publisher_review add primary key (problem_id);
do $$
begin
  if (select count(*) from archive_publisher_review) <> 81
    or (select count(*) from archive_publisher_review where variant <> 'even') <> 75
    or exists (
      select 1 from archive_publisher_review
      group by session_id, section, question_no, copies
      having count(*) <> copies or count(*) filter (where variant <> 'even') <> 1
        or count(*) filter (where variant = 'even') <> copies - 1
    ) then
    raise exception 'Historical questions or booklet variants differ from the reviewed publisher list';
  end if;
end $$;

-- An existing decision, including a cleared tag, protects the entire booklet pair.
insert into public.problem_difficulties (problem_id, level, classification_method, source_url, rule_version)
select r.problem_id, r.level, 'manual', r.source_url, 'archive-publisher-review-v1'
from archive_publisher_review r
where not exists (
  select 1 from archive_publisher_review other
  join public.problem_difficulties d on d.problem_id = other.problem_id
  where (other.session_id, other.section, other.question_no) = (r.session_id, r.section, r.question_no)
)
on conflict (problem_id) do nothing;

commit;
