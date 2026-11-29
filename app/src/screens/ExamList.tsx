import { useMemo, useState } from 'react';
import { useParams, useSearchParams } from 'react-router';
import { listSessions, problemsForSession } from '../lib/data';
import { DIFFICULTIES, EXAM_GROUPS, sessionShortTitle, sessionSubtitle, sessionTitle, type Difficulty } from '../lib/exams';
import { useSaves } from '../lib/useSaves';
import { ProblemRow } from '../components/ProblemRow';
import { BackButton, LoadState, useAsync, useToast } from '../ui';

type Sort = 'num' | 'save' | Difficulty;

export default function ExamList() {
  const { group = 'kice-9' } = useParams();
  const [params, setParams] = useSearchParams();
  const [sort, setSort] = useState<Sort>('num');
  const toast = useToast();
  const g = EXAM_GROUPS.find((x) => x.key === group) ?? EXAM_GROUPS[1];

  const sessions = useAsync(async () => (await listSessions()).filter(g.matches), [g.key]);
  const sessionId = params.get('s') ?? sessions.data?.[0]?.id ?? null;
  const session = sessions.data?.find((s) => s.id === sessionId) ?? null;

  const problems = useAsync(async () => (sessionId ? problemsForSession(sessionId) : []), [sessionId]);
  const ids = useMemo(() => (problems.data ?? []).map((p) => p.id), [problems.data]);
  const saves = useSaves(ids, toast.show);

  const shown = useMemo(() => {
    const list = problems.data ?? [];
    if (sort === 'num') return list;
    if (sort === 'save') return [...list].sort((a, b) => (saves.get(b.id)?.count ?? 0) - (saves.get(a.id)?.count ?? 0));
    return list.filter((p) => p.difficulty === sort);
  }, [problems.data, sort, saves]);

  return (
    <div className="page" style={{ gap: 16, paddingTop: 12 }}>
      <BackButton />
      <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
        <span className="tag" style={{ alignSelf: 'flex-start' }}>
          {g.label} · {g.note}
        </span>
        <h1 style={{ fontSize: 26 }}>{session ? sessionTitle(session) : g.label}</h1>
        {session && sessionSubtitle(session) && <span className="note">{sessionSubtitle(session)}</span>}
      </div>

      <LoadState loading={sessions.loading} error={sessions.error} onRetry={sessions.reload} empty={sessions.data?.length === 0 && '아직 등록된 시험이 없어요.'} />

      {!!sessions.data?.length && (
        <div className="scroll-x" role="group" aria-label="시험 회차">
          {sessions.data.map((s) => (
            <button key={s.id} className="chip" aria-pressed={s.id === sessionId} onClick={() => setParams({ s: s.id }, { replace: true })}>
              {sessionShortTitle(s)}
            </button>
          ))}
        </div>
      )}

      {session && (
        <div className="chips" role="group" aria-label="정렬과 난이도">
          {(
            [
              ['num', '번호 순'],
              ['save', '많이 저장한 순'],
              ...DIFFICULTIES,
            ] as [Sort, string][]
          ).map(([k, label]) => (
            <button key={k} className="chip" aria-pressed={sort === k} onClick={() => setSort(k)}>
              {label}
            </button>
          ))}
        </div>
      )}

      {session && (
        <div>
          <LoadState
            loading={problems.loading}
            error={problems.error}
            onRetry={problems.reload}
            empty={!problems.loading && shown.length === 0 && (problems.data?.length ? '이 난이도로 분류된 문항이 없어요.' : '이 시험은 문항을 준비 중이에요.')}
          />
          {!problems.loading &&
            shown.map((p) => <ProblemRow key={p.id} p={p} inSession saves={saves.get(p.id)} onToggleSave={() => saves.toggle(p.id)} />)}
        </div>
      )}
      {toast.node}
    </div>
  );
}
