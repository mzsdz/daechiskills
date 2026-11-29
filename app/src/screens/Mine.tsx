import { useMemo, useState } from 'react';
import { Link } from 'react-router';
import { mySavedIds, problemsByIds } from '../lib/data';
import { questionTitle } from '../lib/exams';
import { useAuth } from '../lib/auth';
import { listProgress, type Status } from '../lib/progress';
import { useSaves } from '../lib/useSaves';
import { ProblemRow } from '../components/ProblemRow';
import { LoadState, useAsync, useToast } from '../ui';

type Tab = 'save' | Extract<Status, 'done' | 'wrong'>;
const HEAD: Record<Tab, string> = { save: '이어서 풀기', done: '최근에 푼 문제', wrong: '다시 풀 오답' };

export default function Mine() {
  const { user, ready, signIn } = useAuth();
  const toast = useToast();
  const [tab, setTab] = useState<Tab>('save');

  const data = useAsync(async () => {
    const [saved, progress] = await Promise.all([user ? mySavedIds(user.id) : Promise.resolve([] as string[]), listProgress(user?.id ?? null)]);
    const status = new Map(progress.map((e) => [e.problem_id, e.status]));
    const ids = [...new Set([...saved, ...progress.map((e) => e.problem_id)])];
    const cards = await problemsByIds(ids);
    return { saved, progress, status, cards: new Map(cards.map((c) => [c.id, c])) };
  }, [user?.id, ready]);

  const lists = useMemo(() => {
    const d = data.data;
    if (!d) return { save: [], done: [], wrong: [] };
    const pick = (ids: string[]) => ids.map((id) => d.cards.get(id)).filter((c) => !!c);
    return {
      // 저장했지만 아직 풀었음으로 기록하지 않은 문제를 먼저.
      save: pick([...d.saved].sort((a, b) => Number(d.status.get(a) === 'done') - Number(d.status.get(b) === 'done'))),
      done: pick(d.progress.filter((e) => e.status === 'done').map((e) => e.problem_id)),
      wrong: pick(d.progress.filter((e) => e.status === 'wrong').map((e) => e.problem_id)),
    };
  }, [data.data]);

  const current = lists[tab];
  const saves = useSaves(
    useMemo(() => current.map((c) => c.id), [current]),
    toast.show,
  );

  const shareWrong = async () => {
    if (!lists.wrong.length) return toast.show('오답으로 기록한 문제가 아직 없어요');
    const lines = lists.wrong.map((c) => `· ${c.session && c.question ? questionTitle(c.session, c.question) : c.title}  ${location.origin}/app/p/${c.id}`);
    const text = `내 오답 리스트 (${lists.wrong.length}문제)\n${lines.join('\n')}`;
    try {
      if (navigator.share) await navigator.share({ title: '대치스킬스 오답 리스트', text });
      else {
        await navigator.clipboard.writeText(text);
        toast.show('링크를 복사했어요');
      }
    } catch {
      /* 공유 창을 닫은 경우 */
    }
  };

  return (
    <div className="page">
      <div className="row-between" style={{ alignItems: 'flex-end' }}>
        <div>
          <div className="eyebrow">대치스킬스</div>
          <h1 style={{ fontSize: 34 }}>내 문제</h1>
        </div>
      </div>

      <div className="counters" role="group" aria-label="내 문제 분류">
        {(
          [
            ['save', '저장'],
            ['done', '풀었음'],
            ['wrong', '오답'],
          ] as [Tab, string][]
        ).map(([k, label]) => (
          <button key={k} className="counter" aria-pressed={tab === k} onClick={() => setTab(k)}>
            <span>{label}</span>
            <strong>{data.data ? lists[k].length : '–'}</strong>
          </button>
        ))}
      </div>

      {ready && !user && (
        <button className="banner" onClick={signIn} style={{ background: 'var(--yellow-soft)', color: 'var(--ink)' }}>
          <span>
            <b>구글로 로그인</b>
            <span>저장한 문제와 기록이 어느 기기에서나 보여요</span>
          </span>
        </button>
      )}

      <section>
        <div className="section-head">
          <h2>{HEAD[tab]}</h2>
          {tab === 'save' && <span className="note">안 푼 문제 먼저</span>}
        </div>
        <LoadState
          loading={data.loading}
          error={data.error}
          onRetry={data.reload}
          empty={
            !data.loading &&
            current.length === 0 &&
            (tab === 'save' ? (user ? '저장한 문제가 없어요. 기출 탭에서 책갈피를 눌러 보세요.' : '로그인하면 문제를 저장할 수 있어요.') : '아직 기록이 없어요. 문제 화면에서 풀었음 · 오답을 눌러 보세요.')
          }
        />
        {!data.loading &&
          current.map((c) => (
            <ProblemRow key={c.id} p={c} status={data.data?.status.get(c.id)} saves={saves.get(c.id)} onToggleSave={user ? () => saves.toggle(c.id) : undefined} />
          ))}
      </section>

      <button className="banner" onClick={shareWrong}>
        <span>
          <b>내 오답 리스트 보내기</b>
          <span>링크 하나로 친구가 바로 풀어볼 수 있어요</span>
        </span>
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
          <path d="M12 15V3M7 8l5-5 5 5M5 13v7h14v-7" />
        </svg>
      </button>

      {data.data && data.data.saved.length + data.data.progress.length === 0 && (
        <Link to="/" className="list-link">
          <b>기출 둘러보러 가기</b>
          <span className="note">→</span>
        </Link>
      )}
      {toast.node}
    </div>
  );
}
