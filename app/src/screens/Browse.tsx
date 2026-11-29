import { useEffect, useMemo, useState } from 'react';
import { useSearchParams } from 'react-router';
import { catalog, type ProblemCard } from '../lib/data';
import { difficultyLabel, normalizeDifficulty } from '../lib/exams';
import { useSaves } from '../lib/useSaves';
import { ProblemRow } from '../components/ProblemRow';
import { BackButton, GRADES, LoadState, useToast } from '../ui';

// 난이도별 모아보기와 검색 결과. 기존 카탈로그(최신 시험부터, 24개씩)를 그대로 쓴다.
export default function Browse() {
  const [params, setParams] = useSearchParams();
  const toast = useToast();
  const level = params.get('difficulty') ? normalizeDifficulty(params.get('difficulty')) : undefined;
  const grade = params.get('grade') || undefined;
  const q = params.get('q') || undefined;

  const [items, setItems] = useState<ProblemCard[]>([]);
  const [total, setTotal] = useState<number | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<unknown>(null);
  const key = `${level}|${grade}|${q}`;

  const load = async (offset: number) => {
    setLoading(true);
    setError(null);
    try {
      const res = await catalog({ difficulty: level, grade, q }, offset);
      setItems((prev) => (offset ? [...prev, ...res.items] : res.items));
      if (res.total != null) setTotal(res.total);
    } catch (e) {
      console.error(e);
      setError(e);
    } finally {
      setLoading(false);
    }
  };
  useEffect(() => {
    setItems([]);
    setTotal(null);
    load(0);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [key]);

  const ids = useMemo(() => items.map((p) => p.id), [items]);
  const saves = useSaves(ids, toast.show);
  const title = q ? `“${q}” 검색 결과` : level ? `${difficultyLabel(level)} 모아보기` : '전체 기출';

  const setGrade = (g: string | null) => {
    const next = new URLSearchParams(params);
    if (g) next.set('grade', g);
    else next.delete('grade');
    setParams(next, { replace: true });
  };

  return (
    <div className="page" style={{ gap: 16, paddingTop: 12 }}>
      <BackButton />
      <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
        <h1 style={{ fontSize: 26 }}>{title}</h1>
        <span className="note">{total != null ? `${total}문항 · 최근 시험부터` : ' '}</span>
      </div>
      <div className="chips" role="group" aria-label="학년">
        <button className="chip" aria-pressed={!grade} onClick={() => setGrade(null)}>
          전체
        </button>
        {GRADES.map((g) => (
          <button key={g} className="chip" aria-pressed={grade === g} onClick={() => setGrade(g)}>
            {g}
          </button>
        ))}
      </div>
      <div>
        {items.map((p) => (
          <ProblemRow key={p.id} p={p} saves={saves.get(p.id)} onToggleSave={() => saves.toggle(p.id)} />
        ))}
        <LoadState loading={loading} error={error} onRetry={() => load(items.length)} empty={!loading && !error && items.length === 0 && '조건에 맞는 문항이 없어요.'} />
        {!loading && !error && total != null && items.length < total && (
          <button className="more" onClick={() => load(items.length)}>
            더 보기
          </button>
        )}
      </div>
      {toast.node}
    </div>
  );
}
