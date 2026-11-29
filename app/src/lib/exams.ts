// 시험 이름과 난이도 표기. 화면과 무관한 순수 함수만 둔다(테스트: exams.test.ts).

export type Provider = 'kice' | 'education';

export interface ExamSession {
  id: string;
  calendar_year: number;
  academic_year: number | null;
  month: number;
  grade: '고1' | '고2' | '고3';
  provider: Provider;
  kind: 'mock' | 'csat' | 'education';
}

export interface ExamQuestion {
  id: string;
  session_id: string;
  section: string;
  question_no: number;
  variant: string | null;
  asset_path: string | null;
}

// 기존 분류를 그대로 쓴다(shared/exam-difficulty.mjs 와 같은 키).
export const DIFFICULTIES = [
  ['semi', '준준킬러'],
  ['advanced', '준킬러'],
  ['killer', '킬러'],
] as const;
export type Difficulty = (typeof DIFFICULTIES)[number][0] | 'unclassified';

export function normalizeDifficulty(level: string | null | undefined): Difficulty {
  return DIFFICULTIES.some(([k]) => k === level) ? (level as Difficulty) : 'unclassified';
}

export function difficultyLabel(level: Difficulty): string {
  return DIFFICULTIES.find(([k]) => k === level)?.[1] ?? '미분류';
}

const SECTION_LABELS: Record<string, string> = {
  common: '공통',
  probability: '확통',
  calculus: '미적',
  geometry: '기하',
  math: '수학',
  'math-a': '수학 A',
  'math-b': '수학 B',
  'type-a': 'A형',
  'type-b': 'B형',
  humanities: '인문',
  natural: '자연',
  arts: '예체능',
  'math-a-integral': '미적분',
  'math-a-probability': '확률과 통계',
  'math-a-discrete': '이산수학',
};

export function sectionLabel(section: string): string {
  return SECTION_LABELS[section] ?? section;
}

// 평가원 시험은 시행 연도가 아니라 "학년도"로 부른다. 2024년 9월 시행 = 2025학년도 9월 모평.
export function academicYear(s: ExamSession): number {
  if (s.provider !== 'kice') return s.calendar_year;
  return s.academic_year ?? s.calendar_year + 1;
}

export function sessionTitle(s: ExamSession): string {
  if (s.provider === 'kice') {
    const y = academicYear(s);
    return s.kind === 'csat' ? `${y}학년도 수능` : `${y}학년도 ${s.month}월 모의평가`;
  }
  return `${s.calendar_year}년 ${s.month}월 ${s.grade} 학력평가`;
}

export function sessionShortTitle(s: ExamSession): string {
  if (s.provider === 'kice') {
    const yy = String(academicYear(s)).slice(2);
    return s.kind === 'csat' ? `${yy}학년도 수능` : `${yy}학년도 ${s.month}월 모평`;
  }
  return `${String(s.calendar_year).slice(2)}년 ${s.month}월 ${s.grade} 학평`;
}

// 수험생이 검색하는 코드. 평가원 2025학년도 9월 10번 = 250910, 수능은 11월로 적는다.
export function questionCode(s: ExamSession, no: number): string | null {
  if (s.provider !== 'kice') return null;
  const yy = String(academicYear(s)).slice(2);
  const mm = s.kind === 'csat' ? '11' : String(s.month).padStart(2, '0');
  return `${yy}${mm}${String(no).padStart(2, '0')}`;
}

export function sessionSubtitle(s: ExamSession): string | null {
  return s.provider === 'kice' ? `${s.calendar_year}년 ${s.month}월 시행` : null;
}

export function questionTitle(s: ExamSession, q: Pick<ExamQuestion, 'section' | 'question_no'>): string {
  const sec = q.section === 'common' || q.section === 'math' ? '' : ` ${sectionLabel(q.section)}`;
  return `${sessionShortTitle(s)}${sec} ${q.question_no}번`;
}

// 홈의 시험별 묶음.
export interface ExamGroup {
  key: string;
  label: string;
  note: string;
  tint: 'yellow' | 'green' | 'pink';
  matches: (s: ExamSession) => boolean;
}

export const EXAM_GROUPS: ExamGroup[] = [
  { key: 'kice-6', label: '6월 모평', note: '평가원', tint: 'yellow', matches: (s) => s.provider === 'kice' && s.kind === 'mock' && s.month === 6 },
  { key: 'kice-9', label: '9월 모평', note: '평가원', tint: 'green', matches: (s) => s.provider === 'kice' && s.kind === 'mock' && s.month === 9 },
  { key: 'csat', label: '수능', note: '평가원', tint: 'pink', matches: (s) => s.provider === 'kice' && s.kind === 'csat' },
  { key: 'edu-3', label: '고3 학평', note: '교육청', tint: 'green', matches: (s) => s.provider === 'education' && s.grade === '고3' },
  { key: 'edu-2', label: '고2 학평', note: '교육청', tint: 'pink', matches: (s) => s.provider === 'education' && s.grade === '고2' },
  { key: 'edu-1', label: '고1 학평', note: '교육청', tint: 'yellow', matches: (s) => s.provider === 'education' && s.grade === '고1' },
];

export function sortSessions(list: ExamSession[]): ExamSession[] {
  return [...list].sort((a, b) => b.calendar_year - a.calendar_year || b.month - a.month || a.grade.localeCompare(b.grade));
}

const SECTION_ORDER = ['common', 'math', 'probability', 'calculus', 'geometry'];
export function sortQuestions<T extends Pick<ExamQuestion, 'section' | 'question_no'>>(list: T[]): T[] {
  const rank = (s: string) => (SECTION_ORDER.includes(s) ? SECTION_ORDER.indexOf(s) : SECTION_ORDER.length);
  return [...list].sort((a, b) => rank(a.section) - rank(b.section) || a.section.localeCompare(b.section) || a.question_no - b.question_no);
}
