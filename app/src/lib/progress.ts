import { supabase } from './supabase';

// 풀었음 / 오답 / 패스. 로그인하면 problem_progress 테이블에 저장한다.
// 테이블이 아직 없거나(마이그레이션 전) 로그인 전이면 이 기기에만 저장한다.
export type Status = 'done' | 'wrong' | 'pass';
export interface ProgressEntry {
  problem_id: string;
  status: Status;
  updated_at: string;
}

const LOCAL_KEY = 'daechi-progress-v1';
let remoteMissing = false;

function readLocal(): Record<string, ProgressEntry> {
  try {
    return JSON.parse(localStorage.getItem(LOCAL_KEY) || '{}');
  } catch {
    return {};
  }
}
function writeLocal(v: Record<string, ProgressEntry>) {
  try {
    localStorage.setItem(LOCAL_KEY, JSON.stringify(v));
  } catch {
    /* 저장 공간이 없으면 조용히 넘어간다 */
  }
}

const isMissingTable = (e: { code?: string } | null) => !!e && (e.code === '42P01' || e.code === 'PGRST205');

export async function listProgress(userId: string | null): Promise<ProgressEntry[]> {
  const local = Object.values(readLocal());
  if (!userId || remoteMissing) return local;
  const r = await supabase.from('problem_progress').select('problem_id,status,updated_at').eq('user_id', userId).order('updated_at', { ascending: false });
  if (isMissingTable(r.error)) {
    remoteMissing = true;
    return local;
  }
  if (r.error) throw r.error;
  return r.data as ProgressEntry[];
}

export async function setProgress(userId: string | null, problemId: string, status: Status | null) {
  const local = readLocal();
  if (status) local[problemId] = { problem_id: problemId, status, updated_at: new Date().toISOString() };
  else delete local[problemId];
  if (!userId || remoteMissing) return writeLocal(local);

  const t = supabase.from('problem_progress');
  const r = status
    ? await t.upsert({ user_id: userId, problem_id: problemId, status, updated_at: new Date().toISOString() }, { onConflict: 'user_id,problem_id' })
    : await t.delete().eq('user_id', userId).eq('problem_id', problemId);
  if (isMissingTable(r.error)) {
    remoteMissing = true;
    return writeLocal(local);
  }
  if (r.error) throw r.error;
}
