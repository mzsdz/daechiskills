-- Reviewed 2026-12-25 KST. 151 new archive decisions, 180 records including even booklets.
-- Each entry records the actual calendar date, section, original question number and
-- publisher's printed reference, symbol, PDF page (one-based) and the reasoning checked.
-- The author names every included track. Do not transfer numeric rates between tracks.
-- Editorial mapping for these editions of 이동훈 기출문제집 (no numeric rates inferred)
-- ★★★ 최고난문 / 킬러 -> killer, ●●● 상대적으로 높음 / 준킬러 -> advanced,
-- ○○○ 교과서 연습문제 초과 / 비킬러 중 상 -> semi. ○ and ○○ are excluded.
-- 2028 legend https://orbi.kr/download/united/80712663/1#page=4
-- 2025 legend https://orbi.kr/download/united/65497842/1#page=5
-- 2026 고1 uses the same symbols. https://orbi.kr/00070798256
-- Manual decisions and resets take precedence over this review.
begin;

create temp table archive_supplement_review on commit drop as
with items(session_id, year, month, grade, provider, section, number, copies, level, source_url) as (values
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 53쪽 · U019 ●●● (1994(1차)-공통7)
  -- 꺾은선 그래프의 구간을 나눠 합성함수 개형 판별
  ('f8bff98b3003cf695006960eaabdf110'::uuid, 1993, 8, '고3', 'kice', 'math', 7, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=53'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 126쪽 · C152 ○○○ (1994(1차)-공통9)
  -- 정다각형의 서로 다른 대각선 길이의 개수 합산
  ('f8bff98b3003cf695006960eaabdf110'::uuid, 1993, 8, '고3', 'kice', 'math', 9, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=126'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 168쪽 · D062 ○○○ (1994(1차)-공통11)
  -- 연속인 짝함수의 대칭성과 최댓값 조건으로 보기 검토
  ('f8bff98b3003cf695006960eaabdf110'::uuid, 1993, 8, '고3', 'kice', 'math', 11, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=168'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 248쪽 · F025 ○○○ (1994(2차)-공통3)
  -- 이차함수 그래프와 누적 넓이로 정적분의 최솟값 판별
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 104쪽 · F026 ○○○ (1994(2차)-공통3) https://orbi.kr/download/united/65497842/1#page=104
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 3, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=248'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 87쪽 · C018 ○○○ (1994(2차)-공통4)
  -- 등차수열의 합과 자연수 조건을 함께 적용
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 4, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=87'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 121쪽 · C136 ○○○ (1994(2차)-공통11)
  -- 나뭇가지 모양의 배열에서 숫자열의 순서 추적
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 19쪽 · C170 ○○○ (1994(2차)-공통11) https://orbi.kr/download/united/65497842/1#page=19
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 11, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=121'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 13쪽 · R024 ○○○ (1994(2차)-공통12)
  -- 정수 계수 다항식의 성질을 이용한 증명 완성
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 12, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=13'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 51쪽 · A149 ○○○ (1994(2차)-공통13)
  -- 로그부등식을 곱의 범위로 바꿔 자연수 순서쌍 계산
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 13, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=51'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 19쪽 · R044 ★★★ (1994(2차)-공통16)
  -- 두 이차부등식의 해가 동시에 존재할 필요충분조건 도출
  ('615092ba5cf93c58a92a4d6d464d2b99'::uuid, 1993, 11, '고3', 'kice', 'math', 16, 1, 'killer',
   'https://orbi.kr/download/united/70798256/1#page=19'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 340쪽 · H120 ○○○ (1995-인문예체능16)
  -- 독립사건·배반사건과 조건부확률 관계를 보기별로 판단
  ('6dcfa75502900be4aac65f15746554a8'::uuid, 1994, 11, '고3', 'kice', 'humanities-arts', 16, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=340'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 52쪽 · U016 ○○○ (1995-인문예체능18/자연18)
  -- 그래프에서 합성함수 방정식의 해를 역순으로 추적
  ('6dcfa75502900be4aac65f15746554a8'::uuid, 1994, 11, '고3', 'kice', 'humanities-arts', 18, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=52'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 182쪽 · E022 ○○○ (1995-인문예체능25/자연25)
  -- 미분을 반복하는 점화식에서 상수항 계산
  ('6dcfa75502900be4aac65f15746554a8'::uuid, 1994, 11, '고3', 'kice', 'humanities-arts', 25, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=182'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 52쪽 · U016 ○○○ (1995-인문예체능18/자연18)
  -- 그래프에서 합성함수 방정식의 해를 역순으로 추적
  ('6dcfa75502900be4aac65f15746554a8'::uuid, 1994, 11, '고3', 'kice', 'natural', 18, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=52'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 182쪽 · E022 ○○○ (1995-인문예체능25/자연25)
  -- 미분을 반복하는 점화식에서 상수항 계산
  ('6dcfa75502900be4aac65f15746554a8'::uuid, 1994, 11, '고3', 'kice', 'natural', 25, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=182'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 333쪽 · H100 ○○○ (1996-인문예체능22/자연22)
  -- 두 번 뽑은 수의 대소 관계에 대한 확률 증명
  ('58440c7c469290b0eaa535c215af80cb'::uuid, 1995, 11, '고3', 'kice', 'humanities-arts', 22, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=333'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 56쪽 · U031 ○○○ (1996-인문예체능23/자연23)
  -- 역함수와 원함수의 교점이 두 개가 되는 조건 계산
  ('58440c7c469290b0eaa535c215af80cb'::uuid, 1995, 11, '고3', 'kice', 'humanities-arts', 23, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=56'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 333쪽 · H100 ○○○ (1996-인문예체능22/자연22)
  -- 두 번 뽑은 수의 대소 관계에 대한 확률 증명
  ('58440c7c469290b0eaa535c215af80cb'::uuid, 1995, 11, '고3', 'kice', 'natural', 22, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=333'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 56쪽 · U031 ○○○ (1996-인문예체능23/자연23)
  -- 역함수와 원함수의 교점이 두 개가 되는 조건 계산
  ('58440c7c469290b0eaa535c215af80cb'::uuid, 1995, 11, '고3', 'kice', 'natural', 23, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=56'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 64쪽 · B028 ○○○ (1997-인문예체능27)
  -- 세 각의 합과 양수의 관계를 이용해 삼각식의 최댓값 계산
  ('48658246361c8a2930d58e1691a9a030'::uuid, 1996, 11, '고3', 'kice', 'humanities-arts', 27, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=64'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 40쪽 · T034 ★★★ (1997-인문예체능29/자연29)
  -- 두 방정식의 실근 집합이 겹치는 정도에 따라 순서쌍의 최대 개수 계산
  ('48658246361c8a2930d58e1691a9a030'::uuid, 1996, 11, '고3', 'kice', 'humanities-arts', 29, 1, 'killer',
   'https://orbi.kr/download/united/70798256/1#page=40'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 255쪽 · F043 ○○○ (1997-자연11)
  -- 대칭 관계를 만족하는 함수의 정적분과 함숫값 비교
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 238쪽 · I039 ○○○ (1997-자연11) https://orbi.kr/download/united/65497842/1#page=238
  ('48658246361c8a2930d58e1691a9a030'::uuid, 1996, 11, '고3', 'kice', 'natural', 11, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=255'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 168쪽 · D063 ○○○ (1998-인문예체능6/자연6)
  -- 각 함수의 그래프와 임의의 직선의 교점 존재 여부 비교
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'humanities-arts', 6, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=168'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 347쪽 · H147 ○○○ (1998-인문예체능14/자연14)
  -- 동전 던지기의 이항분포와 대칭성을 이용해 보기 판정
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'humanities-arts', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=347'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 69쪽 · V025 ●●● (1998-인문예체능28/자연28)
  -- 세 개의 다리로 네 섬을 모두 잇는 연결 구조 분류
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 4쪽 · V013 ●●● (1998-인문예체능28/자연28) https://orbi.kr/download/united/30953581/1#page=4
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'humanities-arts', 28, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=69'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 214쪽 · E104 ○○○ (1998-인문예체능29/자연29)
  -- 그래프가 이어지는 두 지점의 미분가능성을 이용해 계수 결정
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'humanities-arts', 29, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=214'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 168쪽 · D063 ○○○ (1998-인문예체능6/자연6)
  -- 각 함수의 그래프와 임의의 직선의 교점 존재 여부 비교
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'natural', 6, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=168'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 347쪽 · H147 ○○○ (1998-인문예체능14/자연14)
  -- 동전 던지기의 이항분포와 대칭성을 이용해 보기 판정
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'natural', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=347'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 69쪽 · V025 ●●● (1998-인문예체능28/자연28)
  -- 세 개의 다리로 네 섬을 모두 잇는 연결 구조 분류
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 4쪽 · V013 ●●● (1998-인문예체능28/자연28) https://orbi.kr/download/united/30953581/1#page=4
  ('049e4387eb81c55ec432577112a925f4'::uuid, 1997, 11, '고3', 'kice', 'natural', 28, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=69'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 40쪽 · T032 ○○○ (2000-인문9/예체능9/자연9)
  -- 부분집합 원소의 합과 포함 관계를 이용해 보기 검토
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'arts', 9, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=40'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 24쪽 · S013 ○○○ (2000-인문17/예체능17/자연17)
  -- 좌표와 기울기로 삼각형의 세 수직이등분선이 한 점에서 만남을 증명
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'arts', 17, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=24'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 40쪽 · T032 ○○○ (2000-인문9/예체능9/자연9)
  -- 부분집합 원소의 합과 포함 관계를 이용해 보기 검토
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'humanities', 9, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=40'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 24쪽 · S013 ○○○ (2000-인문17/예체능17/자연17)
  -- 좌표와 기울기로 삼각형의 세 수직이등분선이 한 점에서 만남을 증명
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'humanities', 17, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=24'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 40쪽 · T032 ○○○ (2000-인문9/예체능9/자연9)
  -- 부분집합 원소의 합과 포함 관계를 이용해 보기 검토
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'natural', 9, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=40'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 24쪽 · S013 ○○○ (2000-인문17/예체능17/자연17)
  -- 좌표와 기울기로 삼각형의 세 수직이등분선이 한 점에서 만남을 증명
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'natural', 17, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=24'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 57쪽 · B008 ○○○ (2000-자연19)
  -- 삼각함수의 제곱 관계로 분수식의 최솟값 계산
  ('49e05e021290ea3812d3417a07ec85d9'::uuid, 1999, 11, '고3', 'kice', 'natural', 19, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=57'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 52쪽 · U017 ●●● (2001-인문6/예체능6)
  -- 두 함수의 그래프에서 구간별로 합성함수의 값 추적
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'arts', 6, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=52'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 26쪽 · S018 ○○○ (2001-인문13/예체능13/자연13)
  -- 같은 길이의 선분이 만드는 두 정삼각형에서 좌표의 대소 비교
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'arts', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=26'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 64쪽 · V007 ○○○ (2001-인문20/예체능20)
  -- 서로 다른 세 점을 지나는 이차함수의 개수 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 1쪽 · V002 ○○○ (2001-인문20/예체능20) https://orbi.kr/download/united/30953581/1#page=1
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'arts', 20, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=64'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 27쪽 · S020 ★★★ (2001-인문23/예체능23/자연23)
  -- 네 나사까지의 거리 중 최댓값을 최소화하는 로봇 팔의 중심 결정
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'arts', 23, 1, 'killer',
   'https://orbi.kr/download/united/70798256/1#page=27'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 52쪽 · U017 ●●● (2001-인문6/예체능6)
  -- 두 함수의 그래프에서 구간별로 합성함수의 값 추적
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 6, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=52'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 26쪽 · S018 ○○○ (2001-인문13/예체능13/자연13)
  -- 같은 길이의 선분이 만드는 두 정삼각형에서 좌표의 대소 비교
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=26'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 64쪽 · V007 ○○○ (2001-인문20/예체능20)
  -- 서로 다른 세 점을 지나는 이차함수의 개수 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 1쪽 · V002 ○○○ (2001-인문20/예체능20) https://orbi.kr/download/united/30953581/1#page=1
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 20, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=64'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 27쪽 · S020 ★★★ (2001-인문23/예체능23/자연23)
  -- 네 나사까지의 거리 중 최댓값을 최소화하는 로봇 팔의 중심 결정
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'humanities', 23, 1, 'killer',
   'https://orbi.kr/download/united/70798256/1#page=27'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 26쪽 · S018 ○○○ (2001-인문13/예체능13/자연13)
  -- 같은 길이의 선분이 만드는 두 정삼각형에서 좌표의 대소 비교
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'natural', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=26'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 27쪽 · S020 ★★★ (2001-인문23/예체능23/자연23)
  -- 네 나사까지의 거리 중 최댓값을 최소화하는 로봇 팔의 중심 결정
  ('b19400a0f914efdee468a1d524aa23db'::uuid, 2000, 11, '고3', 'kice', 'natural', 23, 1, 'killer',
   'https://orbi.kr/download/united/70798256/1#page=27'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 45쪽 · A126 ○○○ (2002-예체능8)
  -- 평균의 부등식과 지수·로그함수의 성질을 적용해 보기 판정
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 11쪽 · A142 ○○○ (2002-예체능8) https://orbi.kr/download/united/65497842/1#page=11
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'arts', 8, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=45'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 51쪽 · U015 ○○○ (2002-인문21/예체능21/자연21)
  -- 합성함수의 부호를 이차함수의 치역으로 판단
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'arts', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=51'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 49쪽 · A139 ○○○ (2002-인문28/예체능28/자연28)
  -- 로그를 한 문자로 치환해 방정식의 해 계산
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'arts', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=49'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 242쪽 · F008 ○○○ (2002-인문7)
  -- 다항식의 대칭구간 적분을 세 함숫값의 가중합으로 표현
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'humanities', 7, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=242'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 245쪽 · F017 ●●● (2002-인문19)
  -- 합성함수와 적분으로 주어진 항등식에서 다항식의 계수 결정
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'humanities', 19, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=245'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 51쪽 · U015 ○○○ (2002-인문21/예체능21/자연21)
  -- 합성함수의 부호를 이차함수의 치역으로 판단
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'humanities', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=51'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 49쪽 · A139 ○○○ (2002-인문28/예체능28/자연28)
  -- 로그를 한 문자로 치환해 방정식의 해 계산
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'humanities', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=49'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 51쪽 · U015 ○○○ (2002-인문21/예체능21/자연21)
  -- 합성함수의 부호를 이차함수의 치역으로 판단
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'natural', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=51'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 49쪽 · A139 ○○○ (2002-인문28/예체능28/자연28)
  -- 로그를 한 문자로 치환해 방정식의 해 계산
  ('031188dbf64c56cc50eece0494d0e5b5'::uuid, 2001, 11, '고3', 'kice', 'natural', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=49'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 47쪽 · T058 ○○○ (2003(9)-인문6/예체능6)
  -- 두 이차부등식의 해집합 비교
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'arts', 6, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=47'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 47쪽 · T058 ○○○ (2003(9)-인문6/예체능6)
  -- 두 이차부등식의 해집합 비교
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 6, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=47'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 264쪽 · F067 ○○○ (2003(9)-인문14)
  -- 두 근 사이의 적분과 함수의 상수항으로 근의 관계 계산
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=264'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 92쪽 · C037 ○○○ (2003(9)-인문27/자연27)
  -- 이웃한 두 식의 차를 이용해 부분합에서 일반항 유도
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'humanities', 27, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=92'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 92쪽 · C037 ○○○ (2003(9)-인문27/자연27)
  -- 이웃한 두 식의 차를 이용해 부분합에서 일반항 유도
  ('aad0bbcfe341a9b10a05eb7f27e4cae4'::uuid, 2002, 9, '고3', 'kice', 'natural', 27, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=92'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 48쪽 · U003 ○○○ (2003-인문12/예체능12/자연12)
  -- 두 함수의 가중평균으로 정의한 함수의 그래프와 성질 판정
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'arts', 12, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=48'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 32쪽 · S041 ○○○ (2003-인문20/예체능20/자연20)
  -- 삼각형의 닮음과 선분 길이로 그래프 판별
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'arts', 20, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=32'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 30쪽 · S034 ○○○ (2003-인문21/예체능21/자연21)
  -- 원의 접선 조건으로 중심과 직선 사이의 거리 계산
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'arts', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=30'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 48쪽 · U003 ○○○ (2003-인문12/예체능12/자연12)
  -- 두 함수의 가중평균으로 정의한 함수의 그래프와 성질 판정
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'humanities', 12, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=48'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 30쪽 · A086 ●●● (2003-인문14/자연14)
  -- 로그의 밑과 진수에 따른 부등식의 성립 여부 비교
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'humanities', 14, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=30'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 254쪽 · F039 ○○○ (2003-인문16/자연16)
  -- 증가와 감소 구간별로 도함수 절댓값의 적분 계산
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'humanities', 16, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=254'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 32쪽 · S041 ○○○ (2003-인문20/예체능20/자연20)
  -- 삼각형의 닮음과 선분 길이로 그래프 판별
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'humanities', 20, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=32'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 30쪽 · S034 ○○○ (2003-인문21/예체능21/자연21)
  -- 원의 접선 조건으로 중심과 직선 사이의 거리 계산
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'humanities', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=30'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 48쪽 · U003 ○○○ (2003-인문12/예체능12/자연12)
  -- 두 함수의 가중평균으로 정의한 함수의 그래프와 성질 판정
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'natural', 12, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=48'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 30쪽 · A086 ●●● (2003-인문14/자연14)
  -- 로그의 밑과 진수에 따른 부등식의 성립 여부 비교
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'natural', 14, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=30'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 254쪽 · F039 ○○○ (2003-인문16/자연16)
  -- 증가와 감소 구간별로 도함수 절댓값의 적분 계산
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'natural', 16, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=254'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 32쪽 · S041 ○○○ (2003-인문20/예체능20/자연20)
  -- 삼각형의 닮음과 선분 길이로 그래프 판별
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'natural', 20, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=32'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 30쪽 · S034 ○○○ (2003-인문21/예체능21/자연21)
  -- 원의 접선 조건으로 중심과 직선 사이의 거리 계산
  ('0d7dfee742293a807e18582bfa7c8452'::uuid, 2002, 11, '고3', 'kice', 'natural', 21, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=30'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 22쪽 · S009 ○○○ (2004(6)-예체능15)
  -- 정사각형 둘레를 따라 움직이는 점으로 만든 삼각형의 넓이 그래프 판별
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'arts', 15, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=22'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 30쪽 · S035 ○○○ (2004(6)-인문19/예체능19)
  -- 한 원의 접선이 다른 원과 두 점에서 만나는 조건으로 좌표 범위 판정
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'arts', 19, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=30'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 30쪽 · S035 ○○○ (2004(6)-인문19/예체능19)
  -- 한 원의 접선이 다른 원과 두 점에서 만나는 조건으로 좌표 범위 판정
  ('852472821b071fbb2efce3688c3956cd'::uuid, 2003, 6, '고3', 'kice', 'humanities', 19, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=30'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 56쪽 · U032 ○○○ (2004-인문13/예체능13/자연13)
  -- 정사각형의 회전이동을 나타내는 함수의 합성과 역함수 비교
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'arts', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=56'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 56쪽 · U032 ○○○ (2004-인문13/예체능13/자연13)
  -- 정사각형의 회전이동을 나타내는 함수의 합성과 역함수 비교
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=56'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 122쪽 · C138 ●●● (2004-인문15/자연15)
  -- 가지가 갈라지는 위치별로 두 점 사이의 최단 경로 길이 합산
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'humanities', 15, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=122'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 56쪽 · U032 ○○○ (2004-인문13/예체능13/자연13)
  -- 정사각형의 회전이동을 나타내는 함수의 합성과 역함수 비교
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 13, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=56'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 122쪽 · C138 ●●● (2004-인문15/자연15)
  -- 가지가 갈라지는 위치별로 두 점 사이의 최단 경로 길이 합산
  ('051b8a72ea91bb97089e60bf75fa6a8d'::uuid, 2003, 11, '고3', 'kice', 'natural', 15, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=122'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 292쪽 · G056 ○○○ (2006-가형30이산수학)
  -- 네 종류의 사탕에 각각 주어진 수량 제한을 반영해 중복조합 계산
  ('51bc013a97cf29a35ffa875ca0f04662'::uuid, 2005, 11, '고3', 'kice', 'math-a-discrete', 30, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=292'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 361쪽 · I021 ○○○ (2006-가형27확률통계)
  -- 확률분포의 기댓값을 다항식의 도함수와 연결
  ('51bc013a97cf29a35ffa875ca0f04662'::uuid, 2005, 11, '고3', 'kice', 'math-a-probability', 27, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=361'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 348쪽 · H150 ○○○ (2006-가형29확률통계)
  -- 복원추출로 빨간 공이 나온 횟수에 따라 상자를 잘못 판단할 확률 계산
  ('51bc013a97cf29a35ffa875ca0f04662'::uuid, 2005, 11, '고3', 'kice', 'math-a-probability', 29, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=348'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 75쪽 · V050 ○○○ (2006-가형30확률통계)
  -- 네 사람이 고른 휴양지 중 세 사람의 선택만 일치하는 경우 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 11쪽 · V040 ○○○ (2006-가형30확률통계) https://orbi.kr/download/united/30953581/1#page=11
  ('51bc013a97cf29a35ffa875ca0f04662'::uuid, 2005, 11, '고3', 'kice', 'math-a-probability', 30, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=75'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 323쪽 · H061 ●●● (2007(6)-가형29확률통계)
  -- 서로 배반인 두 사건의 크기를 비교해 순서쌍 계산
  ('ae681cfe82a697d7f3b0be8babb0086e'::uuid, 2006, 6, '고3', 'kice', 'math-a-probability', 29, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=323'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 367쪽 · I045 ○○○ (2007(9)-가형28확률통계)
  -- 상한 과일이 표본에 포함되는지에 따라 판매액의 기댓값 계산
  ('cb49846e7753fccbcb0a03f28e35e61d'::uuid, 2006, 9, '고3', 'kice', 'math-a-probability', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=367'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 386쪽 · I115 ○○○ (2007-가형29확률통계)
  -- 표본 크기에 따른 신뢰구간 길이와 표본평균의 분포 비교
  ('57e5c52b3e1663b72a3465e875a197ce'::uuid, 2006, 11, '고3', 'kice', 'math-a-probability', 29, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=386'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 370쪽 · I057 ○○○ (2008-가형29확률통계)
  -- 누적확률 그래프에서 두 확률변수의 범위에 해당하는 확률 계산
  ('bd35c69ad2afb891418fe4c54a493329'::uuid, 2007, 11, '고3', 'kice', 'math-a-probability', 29, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=370'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 133쪽 · V026 ○○○ (2008(4)고3-가형26이산수학)
  -- 증가함수의 함숫값 하나를 고정하고 나머지 값의 조합 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 25쪽 · V081 ○○○ (2008(4)고3-가형26이산수학) https://orbi.kr/download/united/30953581/1#page=25
  ('942300b9935abb7fce5dc1c7a9560364'::uuid, 2008, 4, '고3', 'education', 'math-a-discrete', 26, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=133'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 172쪽 · D071 ○○○ (2009-가형9)
  -- 구간별로 정의한 합성함수의 연속 조건을 만족하는 그래프 판별
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 9, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=172'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 140쪽 · C183 ○○○ (2009-가형10/나형10)
  -- 수열의 합에 관한 귀납적 증명의 빈칸 추론
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 10, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=140'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 179쪽 · E014 ●●● (2009-가형11)
  -- 최고차항의 차수와 도함수의 극한으로 계수 관계 유도
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 11, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=179'),
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 220쪽 · G139 ●●● (2009-가형14/나형14)
  -- 축과 직선에 번갈아 접하는 원의 반지름 비로 넓이의 무한급수 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 14, 2, 'advanced',
   'https://orbi.kr/download/united/65497842/1#page=220'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 287쪽 · G035 ○○○ (2009-가형15/나형15)
  -- 봉사활동 시간과 날짜 조건에 맞게 일정 배정
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 15, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=287'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 336쪽 · H108 ●●● (2009-가형16/나형16)
  -- 두 주머니에서 구슬을 되넣지 않고 꺼낼 때 숫자가 일치하는 경우 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 16, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=336'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 344쪽 · H137 ●●● (2009-가형17/나형17)
  -- 로그로 정의된 정보량의 성질을 사건의 확률 관계로 증명
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 17, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=344'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 103쪽 · C082 ○○○ (2009-가형23/나형23)
  -- 몫과 나머지가 같은 수를 등차수열로 나타내 합의 범위 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a', 23, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=103'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 308쪽 · H006 ○○○ (2009-가형28확률통계)
  -- 선택한 공의 최솟값을 고정해 조합의 비 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a-probability', 28, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=308'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 372쪽 · I065 ○○○ (2009-가형29확률통계)
  -- 정규분포를 표준화하고 대칭성을 이용해 보기 검토
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-a-probability', 29, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=372'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 140쪽 · C183 ○○○ (2009-가형10/나형10)
  -- 수열의 합에 관한 귀납적 증명의 빈칸 추론
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 10, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=140'),
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 220쪽 · G139 ●●● (2009-가형14/나형14)
  -- 축과 직선에 번갈아 접하는 원의 반지름 비로 넓이의 무한급수 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 14, 2, 'advanced',
   'https://orbi.kr/download/united/65497842/1#page=220'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 287쪽 · G035 ○○○ (2009-가형15/나형15)
  -- 봉사활동 시간과 날짜 조건에 맞게 일정 배정
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 15, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=287'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 336쪽 · H108 ●●● (2009-가형16/나형16)
  -- 두 주머니에서 구슬을 되넣지 않고 꺼낼 때 숫자가 일치하는 경우 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 16, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=336'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 344쪽 · H137 ●●● (2009-가형17/나형17)
  -- 로그로 정의된 정보량의 성질을 사건의 확률 관계로 증명
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 17, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=344'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 103쪽 · C082 ○○○ (2009-가형23/나형23)
  -- 몫과 나머지가 같은 수를 등차수열로 나타내 합의 범위 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 23, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=103'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 366쪽 · I043 ○○○ (2009-나형30)
  -- 두 주사위의 눈으로 결정한 시행의 성공 확률과 분산 계산
  ('fad68b3d4ccdc062c501262bcf3a80e8'::uuid, 2008, 11, '고3', 'kice', 'math-b', 30, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=366'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 171쪽 · D070 ○○○ (2010(6)-가형10)
  -- 그래프에서 좌우극한을 읽고 식의 극한 비교
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 10, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=171'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 367쪽 · I047 ●●● (2010(6)-가형13)
  -- 추가된 부품의 종류에 따라 이항분포의 모수 계산
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 13, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=367'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 193쪽 · E054 ○○○ (2010(6)-가형14)
  -- 극댓값과 도함수의 관계를 보기별로 검토
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=193'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 303쪽 · G096 ●●● (2010(6)-가형15/나형15)
  -- 다항식의 계수를 비교해 조합식의 합 유도
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 15, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=303'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 39쪽 · A109 ○○○ (2010(6)-가형16/나형16)
  -- 로그함수 그래프와 직선에서 반복해 얻은 점으로 사각형의 넓이 표현
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 16, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=39'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 231쪽 · E141 ○○○ (2010(6)-가형20)
  -- 수직이등분선과 삼각형의 넓이를 이용해 최댓값 계산
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 20, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=231'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 89쪽 · C022 ○○○ (2010(6)-가형22/나형22)
  -- 부분합 그래프의 높이 차를 이용해 부등식을 만족하는 첨자 판별
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 22, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=89'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 230쪽 · E137 ○○○ (2010(6)-가형24)
  -- 극값과 절댓값 함수의 미분가능성에서 도함수의 비 유도
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a', 24, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=230'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 292쪽 · G055 ○○○ (2010(6)-가형30이산수학)
  -- 세 가지 색의 색연필을 한 자루씩 이상 선택하는 중복조합 계산
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a-discrete', 30, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=292'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 339쪽 · H116 ●●● (2010(6)-가형30확률통계)
  -- 차량별 빈자리를 고려해 두 사람이 같은 차에 배정될 확률 계산
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-a-probability', 30, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=339'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 303쪽 · G096 ●●● (2010(6)-가형15/나형15)
  -- 다항식의 계수를 비교해 조합식의 합 유도
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-b', 15, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=303'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 65쪽 · V011 ●●● (2010(6)-나형29)
  -- 인접한 영역의 색과 물감의 양을 고려해 동심원 색칠 방법 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 3쪽 · V008 ●●● (2010(6)-나형29) https://orbi.kr/download/united/30953581/1#page=3
  ('7374c33ce97e060eb3175d2ce190b055'::uuid, 2009, 6, '고3', 'kice', 'math-b', 29, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=65'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 305쪽 · G100 ●●● (2010(9)-가형10/나형10)
  -- 연속하는 수가 없는 카드 선택을 경우별로 나눠 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 10, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=305'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 88쪽 · C020 ○○○ (2010(9)-가형14/나형14)
  -- 홀수항과 짝수항을 짝지어 지수의 합 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=88'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 226쪽 · E129 ●●● (2010(9)-가형24)
  -- 접선과 도함수 조건으로 사차함수가 항상 지나는 점 추론
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a', 24, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=226'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 372쪽 · I067 ○○○ (2010(9)-가형28확률통계)
  -- 같은 꼬리 확률을 표준화하여 두 정규분포의 관계 유도
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a-probability', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=372'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 344쪽 · H135 ●●● (2010(9)-가형29확률통계)
  -- 앞 경기 결과에 따라 다음 대진이 바뀌는 경로별 확률 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-a-probability', 29, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=344'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 120쪽 · C133 ○○○ (2010(9)-나형7)
  -- 동심원과 두 직선이 만드는 교점의 순서와 좌표 계산
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 18쪽 · C165 ○○○ (2010(9)-나형7) https://orbi.kr/download/united/65497842/1#page=18
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 7, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=120'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 305쪽 · G100 ●●● (2010(9)-가형10/나형10)
  -- 연속하는 수가 없는 카드 선택을 경우별로 나눠 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 10, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=305'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 309쪽 · H011 ○○○ (2010(9)-나형12)
  -- 세 수의 합과 곱에 대한 조건을 동시에 만족하는 경우 분류
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 12, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=309'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 88쪽 · C020 ○○○ (2010(9)-가형14/나형14)
  -- 홀수항과 짝수항을 짝지어 지수의 합 계산
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=88'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 372쪽 · I066 ○○○ (2010(9)-나형29)
  -- 정규분포의 누적확률을 비교해 보기 검토
  ('a686de8d5d554507bff29fba31214054'::uuid, 2009, 9, '고3', 'kice', 'math-b', 29, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=372'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 79쪽 · V062 ●●● (2010-가형12/나형12)
  -- 조합식의 합을 수학적 귀납법으로 증명
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 16쪽 · V053 ●●● (2010-가형12/나형12) https://orbi.kr/download/united/30953581/1#page=16
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 12, 2, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=79'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 113쪽 · C116 ○○○ (2010-가형22/나형22)
  -- 곡선과 대칭이동으로 생성되는 점의 좌표 규칙 추적
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 22, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=113'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 94쪽 · C046 ○○○ (2010-나형24)
  -- 등비중항의 조건을 소인수의 지수에 적용
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 24, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=94'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 343쪽 · H131 ○○○ (2010-나형29)
  -- 같은 수가 여러 면에 적힌 정육면체에서 눈의 합과 홀수 조건을 적용
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 29, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=343'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 91쪽 · C033 ●●● (2010-나형30)
  -- 홀수항과 짝수 번째 부분합의 규칙을 결합해 특정 항 계산
  ('1cc758d0b25db12e831d33e21065d44d'::uuid, 2009, 11, '고3', 'kice', 'math-b', 30, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=91'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 163쪽 · D050 ○○○ (2011(6)-가형11)
  -- 한 점의 함숫값을 바꿨을 때 극한과 연속성 판정
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 94쪽 · D064 ○○○ (2011(6)-가형11) https://orbi.kr/download/united/65497842/1#page=94
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 11, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=163'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 226쪽 · E130 ●●● (2011(6)-가형12)
  -- 사차함수의 근과 도함수의 부호로 실근의 형태 판정
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 12, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=226'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 139쪽 · C181 ○○○ (2011(6)-가형13/나형13)
  -- 수열의 점화식을 이용한 수학적 귀납법의 증명 과정 검토
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 13, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=139'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 347쪽 · H148 ○○○ (2011(6)-가형14)
  -- 정육각형 탁자에서 주사위를 전달하는 방향별로 도착 확률 계산
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 14, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=347'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 191쪽 · E049 ●●● (2011(6)-가형15)
  -- 삼차함수 그래프와 접선의 위치 관계 판정
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 15, 1, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=191'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 193쪽 · E053 ○○○ (2011(6)-가형16)
  -- 구간의 경계에서 연속성·미분가능성과 극값 조건 비교
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 16, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=193'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 66쪽 · V012 ●●● (2011(6)-가형17/나형17)
  -- 주어진 삼각형을 내부에 포함하는 격자 사각형 개수 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 3쪽 · V011 ●●● (2011(6)-가형17/나형17) https://orbi.kr/download/united/30953581/1#page=3
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a', 17, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=66'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 343쪽 · H134 ○○○ (2011(6)-가형30확률통계)
  -- 첫 세트를 이긴 뒤 탁구 경기의 두 가지 종료 조건에 따라 승리 확률 계산
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-a-probability', 30, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=343'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 139쪽 · C181 ○○○ (2011(6)-가형13/나형13)
  -- 수열의 점화식을 이용한 수학적 귀납법의 증명 과정 검토
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-b', 13, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=139'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 66쪽 · V012 ●●● (2011(6)-가형17/나형17)
  -- 주어진 삼각형을 내부에 포함하는 격자 사각형 개수 계산
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 3쪽 · V011 ●●● (2011(6)-가형17/나형17) https://orbi.kr/download/united/30953581/1#page=3
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-b', 17, 1, 'advanced',
   'https://orbi.kr/download/united/70798256/1#page=66'),
  -- 2026 이동훈 기출문제집 고1 수학 · PDF 77쪽 · V057 ○○○ (2011(6)-나형23)
  -- 두 사람이 가입한 동아리의 교집합 크기별로 경우 분류
  -- 2021 이동훈 기출문제집 순열과 조합 고1 · PDF 16쪽 · V054 ○○○ (2011(6)-나형23) https://orbi.kr/download/united/30953581/1#page=16
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-b', 23, 1, 'semi',
   'https://orbi.kr/download/united/70798256/1#page=77'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 284쪽 · G025 ○○○ (2011(6)-나형28)
  -- 두 지사장의 근무지까지의 거리를 비교해 발령 가능한 경우 계산
  ('fe26465eda882d2d02931dae1a03864a'::uuid, 2010, 6, '고3', 'kice', 'math-b', 28, 1, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=284'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 166쪽 · D058 ●●● (2011-가형8)
  -- 구간별로 정의된 함수의 불연속점과 곱의 연속성 판정
  -- 2025 이동훈 기출문제집 평가원 편 맛보기 · PDF 97쪽 · D072 ●●● (2011-가형8) https://orbi.kr/download/united/65497842/1#page=97
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a', 8, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=166'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 377쪽 · I084 ●●● (2011-가형13/나형13)
  -- 조건별 교통수단 이용 비율과 거리의 정규분포를 결합
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a', 13, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=377'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 136쪽 · C175 ●●● (2011-가형23/나형23)
  -- 서로 다른 두 거듭제곱의 곱에서 중복되는 값을 제외하고 개수 합산
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a', 23, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=136'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 338쪽 · H113 ○○○ (2011-가형27확률통계)
  -- 남녀 선수를 짝짓는 경우를 구분해 확률 계산
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-a-probability', 27, 2, 'semi',
   'https://orbi.kr/download/united/80712663/1#page=338'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 377쪽 · I084 ●●● (2011-가형13/나형13)
  -- 조건별 교통수단 이용 비율과 거리의 정규분포를 결합
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-b', 13, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=377'),
  -- 2028 이동훈 기출문제집 평가원 편 · PDF 136쪽 · C175 ●●● (2011-가형23/나형23)
  -- 서로 다른 두 거듭제곱의 곱에서 중복되는 값을 제외하고 개수 합산
  ('1327cf0eedf0a2c172abb5c3b77db210'::uuid, 2010, 11, '고3', 'kice', 'math-b', 23, 2, 'advanced',
   'https://orbi.kr/download/united/80712663/1#page=136')
)
select p.id as problem_id, q.session_id, q.section, q.question_no, q.variant,
       items.copies, items.level, items.source_url
from items
join public.exam_sessions s on (s.id, s.calendar_year, s.month, s.grade, s.provider)
  = (items.session_id, items.year, items.month, items.grade, items.provider)
join public.exam_questions q on (q.session_id, q.section, q.question_no)
  = (s.id, items.section, items.number)
join public.problems p on p.exam_question_id = q.id and p.public and not p.withdrawn;

alter table archive_supplement_review add primary key (problem_id);
do $$
begin
  if (select count(*) from archive_supplement_review) <> 180
    or (select count(*) from archive_supplement_review where variant <> 'even') <> 151
    or exists (
      select 1 from archive_supplement_review
      group by session_id, section, question_no, copies
      having count(*) <> copies or count(*) filter (where variant <> 'even') <> 1
        or count(*) filter (where variant = 'even') <> copies - 1
    ) then
    raise exception 'Historical questions or booklet variants differ from the reviewed publisher list';
  end if;
end $$;

-- An existing decision, including a cleared tag, protects the entire booklet pair.
insert into public.problem_difficulties (problem_id, level, classification_method, source_url, rule_version)
select r.problem_id, r.level, 'manual', r.source_url, 'archive-supplement-review-v1'
from archive_supplement_review r
where not exists (
  select 1 from archive_supplement_review other
  join public.problem_difficulties d on d.problem_id = other.problem_id
  where (other.session_id, other.section, other.question_no) = (r.session_id, r.section, r.question_no)
)
on conflict (problem_id) do nothing;

commit;
