import { describe, expect, it } from 'vitest';
import { EXAM_GROUPS, normalizeDifficulty, questionCode, questionTitle, sessionTitle, sortQuestions, type ExamSession } from './exams';

const kice = (calendar_year: number, month: number, kind: ExamSession['kind'] = 'mock'): ExamSession => ({
  id: 'x', calendar_year, academic_year: calendar_year + 1, month, grade: '고3', provider: 'kice', kind,
});

describe('평가원 학년도 표기', () => {
  it('2024년 9월 시행 시험은 2025학년도 9월 모의평가다', () => {
    const s = kice(2024, 9);
    expect(sessionTitle(s)).toBe('2025학년도 9월 모의평가');
    expect(questionCode(s, 10)).toBe('250910');
    expect(questionTitle(s, { section: 'common', question_no: 10 })).toBe('25학년도 9월 모평 10번');
  });

  it('academic_year 가 비어 있어도 시행 연도 + 1 로 계산한다', () => {
    expect(sessionTitle({ ...kice(2023, 6), academic_year: null })).toBe('2024학년도 6월 모의평가');
  });

  it('수능 코드는 11월로 적는다 (2020년 12월 시행 포함)', () => {
    expect(questionCode(kice(2020, 12, 'csat'), 30)).toBe('211130');
    expect(sessionTitle(kice(2025, 11, 'csat'))).toBe('2026학년도 수능');
  });

  it('선택과목 이름을 붙인다', () => {
    expect(questionTitle(kice(2024, 6), { section: 'calculus', question_no: 26 })).toBe('25학년도 6월 모평 미적 26번');
  });
});

describe('교육청 학평 표기', () => {
  const edu: ExamSession = { id: 'y', calendar_year: 2025, academic_year: 2025, month: 6, grade: '고2', provider: 'education', kind: 'education' };
  it('시행 연도와 학년으로 부른다', () => {
    expect(sessionTitle(edu)).toBe('2025년 6월 고2 학력평가');
    expect(questionCode(edu, 29)).toBeNull();
    expect(EXAM_GROUPS.find((g) => g.matches(edu))?.key).toBe('edu-2');
  });
});

describe('기타', () => {
  it('basic 이나 모르는 값은 미분류', () => {
    expect(normalizeDifficulty('basic')).toBe('unclassified');
    expect(normalizeDifficulty('killer')).toBe('killer');
  });
  it('공통 → 선택 순, 번호 순', () => {
    const sorted = sortQuestions([
      { section: 'calculus', question_no: 23 },
      { section: 'common', question_no: 22 },
      { section: 'common', question_no: 1 },
    ]);
    expect(sorted.map((q) => `${q.section}${q.question_no}`)).toEqual(['common1', 'common22', 'calculus23']);
  });
});
