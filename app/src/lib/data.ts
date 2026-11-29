import { supabase } from './supabase';
import { normalizeDifficulty, sortQuestions, sortSessions, type Difficulty, type ExamQuestion, type ExamSession } from './exams';

// 기존 DB(exam_sessions, exam_questions, problems, problem_difficulties, problem_saves)를
// 읽기만 한다. 기출 문제와 난이도 분류는 이 앱이 바꾸지 않는다.

export interface ProblemCard {
  id: string;
  title: string;
  subject: string | null;
  unit: string | null;
  difficulty: Difficulty;
  question?: ExamQuestion;
  session?: ExamSession;
}

function must<T>(r: { data: T | null; error: unknown }): T {
  if (r.error) throw r.error;
  return r.data as T;
}

const chunks = <T,>(xs: T[], n: number) => Array.from({ length: Math.ceil(xs.length / n) }, (_, i) => xs.slice(i * n, i * n + n));

let sessionsCache: Promise<ExamSession[]> | null = null;
export function listSessions(): Promise<ExamSession[]> {
  if (!sessionsCache) {
    const p = (async () => {
      const r = await supabase.from('exam_sessions').select('id,calendar_year,academic_year,month,grade,provider,kind');
      return sortSessions(must(r) as ExamSession[]);
    })();
    sessionsCache = p;
    p.catch(() => (sessionsCache = null));
  }
  return sessionsCache;
}

async function difficultiesFor(ids: string[]): Promise<Map<string, Difficulty>> {
  const map = new Map<string, Difficulty>();
  for (const part of chunks(ids, 150)) {
    if (!part.length) continue;
    const rows = must(await supabase.from('problem_difficulties').select('problem_id,level').in('problem_id', part)) as { problem_id: string; level: string }[];
    for (const r of rows) map.set(r.problem_id, normalizeDifficulty(r.level));
  }
  return map;
}

const PROBLEM_FIELDS = 'id,title,subject,unit,exam_question_id';
type ProblemRow = { id: string; title: string; subject: string | null; unit: string | null; exam_question_id: string | null };

async function attach(problems: ProblemRow[]): Promise<ProblemCard[]> {
  const qids = [...new Set(problems.map((p) => p.exam_question_id).filter(Boolean))] as string[];
  const questions = new Map<string, ExamQuestion>();
  for (const part of chunks(qids, 150)) {
    const rows = must(await supabase.from('exam_questions').select('id,session_id,section,question_no,variant,asset_path').in('id', part)) as ExamQuestion[];
    for (const q of rows) questions.set(q.id, q);
  }
  const [sessions, diff] = await Promise.all([listSessions(), difficultiesFor(problems.map((p) => p.id))]);
  const byId = new Map(sessions.map((s) => [s.id, s]));
  return problems.map((p) => {
    const question = p.exam_question_id ? questions.get(p.exam_question_id) : undefined;
    return {
      id: p.id,
      title: p.title,
      subject: p.subject,
      unit: p.unit,
      difficulty: diff.get(p.id) ?? 'unclassified',
      question,
      session: question ? byId.get(question.session_id) : undefined,
    };
  });
}

// 한 시험의 문항 목록 (공통 → 선택, 번호순). 홀짝형 중 짝수형은 기존처럼 뺀다.
export async function problemsForSession(sessionId: string): Promise<ProblemCard[]> {
  const questions = (must(
    await supabase.from('exam_questions').select('id,session_id,section,question_no,variant,asset_path').eq('session_id', sessionId),
  ) as ExamQuestion[]).filter((q) => q.variant !== 'even');
  if (!questions.length) return [];
  const problems: ProblemRow[] = [];
  for (const part of chunks(questions.map((q) => q.id), 150)) {
    problems.push(
      ...(must(
        await supabase.from('problems').select(PROBLEM_FIELDS).in('exam_question_id', part).eq('public', true).eq('withdrawn', false),
      ) as ProblemRow[]),
    );
  }
  const cards = await attach(problems);
  const order = new Map(sortQuestions(questions).map((q, i) => [q.id, i]));
  return cards.sort((a, b) => (order.get(a.question?.id ?? '') ?? 1e9) - (order.get(b.question?.id ?? '') ?? 1e9));
}

// 난이도별 모아보기와 검색. 기존 카탈로그 함수를 그대로 쓴다(24개씩).
export interface CatalogFilters {
  difficulty?: Difficulty;
  grade?: string;
  q?: string;
}
export async function catalog(f: CatalogFilters, offset: number) {
  const filters: Record<string, string> = {};
  if (f.difficulty) filters.difficulty = f.difficulty;
  if (f.grade) filters.grade = f.grade;
  if (f.q) filters.q = f.q.slice(0, 80);
  const res = must(await supabase.rpc('page_official_exam_catalog', { p_filters: filters, p_offset: offset })) as {
    total: number | null;
    rows: ProblemRow[];
  };
  return { total: res.total, items: await attach(res.rows ?? []) };
}

export async function problemById(id: string): Promise<ProblemCard | null> {
  const rows = must(await supabase.from('problems').select(PROBLEM_FIELDS).eq('id', id).eq('public', true).eq('withdrawn', false).limit(1)) as ProblemRow[];
  if (!rows.length) return null;
  return (await attach(rows))[0];
}

export async function problemsByIds(ids: string[]): Promise<ProblemCard[]> {
  const rows: ProblemRow[] = [];
  for (const part of chunks(ids, 150)) {
    if (part.length) rows.push(...(must(await supabase.from('problems').select(PROBLEM_FIELDS).in('id', part).eq('withdrawn', false)) as ProblemRow[]));
  }
  const cards = await attach(rows);
  const order = new Map(ids.map((id, i) => [id, i]));
  return cards.sort((a, b) => (order.get(a.id) ?? 0) - (order.get(b.id) ?? 0));
}

// 저장 수 (최대 100개씩 묻는 기존 함수).
export async function saveCounts(ids: string[]): Promise<Map<string, { count: number; mine: boolean }>> {
  const map = new Map<string, { count: number; mine: boolean }>();
  for (const part of chunks(ids, 100)) {
    if (!part.length) continue;
    const rows = must(await supabase.rpc('problem_save_counts', { p_problem_ids: part })) as { problem_id: string; save_count: number; saved_by_me: boolean }[];
    for (const r of rows) map.set(r.problem_id, { count: Number(r.save_count), mine: r.saved_by_me });
  }
  return map;
}

export async function setSaved(userId: string, problemId: string, saved: boolean) {
  const t = supabase.from('problem_saves');
  const r = saved
    ? await t.upsert({ user_id: userId, problem_id: problemId }, { onConflict: 'user_id,problem_id', ignoreDuplicates: true })
    : await t.delete().eq('user_id', userId).eq('problem_id', problemId);
  if (r.error) throw r.error;
}

export async function mySavedIds(userId: string): Promise<string[]> {
  const rows = must(await supabase.from('problem_saves').select('problem_id').eq('user_id', userId)) as { problem_id: string }[];
  return rows.map((r) => r.problem_id);
}
