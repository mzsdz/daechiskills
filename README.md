# DAECHI SKILLS

다중 사용자 베타 웹서비스. 원본 MVP 디자인을 유지하며 개발 중입니다.

## 학생용 앱 (`/app`)

`app/` 폴더가 원본 코드입니다(Vite + React). 배포할 때 Vercel이 `npm run build`로 `public/app/`을 만듭니다. 빌드 결과물은 저장소에 올리지 않습니다.

```bash
npm install
npm run dev        # 내 컴퓨터에서 바로 확인 (http://localhost:5173/app/)
npm test           # 시험 이름·학년도 표기 테스트
npm run typecheck
```

- 기출 문제와 난이도는 기존 Supabase 테이블(`exam_sessions`, `exam_questions`, `problems`, `problem_difficulties`)을 읽기만 합니다.
- 저장은 기존 `problem_saves`를 씁니다.
- 풀었음 · 오답 · 패스 기록은 `supabase/migrations/20261130010000_problem_progress.sql`을 적용해야 계정에 저장됩니다. 적용 전에는 기기에만 저장됩니다.
