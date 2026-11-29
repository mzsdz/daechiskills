import { useEffect, useState } from 'react';
import { Link, useParams } from 'react-router';
import { problemById } from '../lib/data';
import { difficultyLabel, questionCode, sectionLabel, sessionShortTitle } from '../lib/exams';
import { useAuth } from '../lib/auth';
import { listProgress, setProgress, type Status } from '../lib/progress';
import { useSaves } from '../lib/useSaves';
import { BackButton, BookmarkIcon, DifficultyTag, LoadState, STATUS_LABEL, useAsync, useGrade, useToast } from '../ui';

const RECORDS: Status[] = ['done', 'wrong', 'pass'];

export default function Problem() {
  const { id = '' } = useParams();
  const { user } = useAuth();
  const [grade] = useGrade();
  const toast = useToast();
  const res = useAsync(() => problemById(id), [id]);
  const p = res.data;
  const saves = useSaves(p ? [p.id] : [], toast.show);
  const save = p ? saves.get(p.id) : undefined;

  const [status, setStatus] = useState<Status | null>(null);
  const [imgFailed, setImgFailed] = useState(false);
  useEffect(() => setImgFailed(false), [id]);
  useEffect(() => {
    listProgress(user?.id ?? null).then(
      (list) => setStatus(list.find((e) => e.problem_id === id)?.status ?? null),
      (e) => console.error(e),
    );
  }, [id, user?.id]);

  const record = async (s: Status) => {
    const next = status === s ? null : s;
    const prev = status;
    setStatus(next);
    try {
      await setProgress(user?.id ?? null, id, next);
      toast.show(next ? `${STATUS_LABEL[next]}으로 기록했어요` : '기록을 지웠어요');
    } catch (e) {
      console.error(e);
      setStatus(prev);
      toast.show('기록하지 못했어요. 다시 시도해 주세요.');
    }
  };

  if (!p)
    return (
      <div className="page">
        <BackButton />
        <LoadState loading={res.loading} error={res.error} onRetry={res.reload} empty={!res.loading && !res.error && '문항을 찾을 수 없어요.'} />
      </div>
    );

  const s = p.session;
  const q = p.question;
  const code = s && q ? questionCode(s, q.question_no) : null;
  const crumb = [p.subject, s && sessionShortTitle(s), q && `${q.section === 'common' || q.section === 'math' ? '' : sectionLabel(q.section) + ' '}${q.question_no}번`, code && `(${code})`]
    .filter(Boolean)
    .join(' · ');
  const image = q?.asset_path || `/media/problems/${p.id}`;

  return (
    <div className="page" style={{ gap: 18, paddingTop: 12 }}>
      <BackButton />
      <div style={{ display: 'flex', flexDirection: 'column', gap: 6, marginTop: -8 }}>
        <span className="note" style={{ fontSize: 13 }}>
          {crumb}
        </span>
        <h1 style={{ fontSize: 28 }}>{p.unit || p.title}</h1>
        <div className="tags">
          <DifficultyTag level={p.difficulty} />
        </div>
      </div>

      {imgFailed ? (
        <a className="qimg-empty" href={`/problems/${p.id}`}>
          문제 원문 페이지에서 보기
        </a>
      ) : (
        <img className="qimg" src={image} alt={`${p.title} 문제`} onError={() => setImgFailed(true)} />
      )}

      <div className="stats">
        <div className="stat t-yellow">
          <b>{save?.count ?? '–'}</b>
          <span>저장</span>
        </div>
        <div className="stat t-green">
          <b>{p.difficulty === 'unclassified' ? '–' : difficultyLabel(p.difficulty)}</b>
          <span>난이도</span>
        </div>
        <div className="stat t-pink">
          <b>{status ? STATUS_LABEL[status] : '–'}</b>
          <span>내 기록</span>
        </div>
      </div>

      <section style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
        <div className="section-head" style={{ margin: 0 }}>
          <h2>내 기록</h2>
          <span className="note">{user ? '내 문제 탭에 모여요' : '로그인 전에는 이 기기에만 저장돼요'}</span>
        </div>
        <div className="seg" role="group" aria-label="내 기록">
          <button aria-pressed={!!save?.mine} onClick={() => saves.toggle(p.id)}>
            저장
          </button>
          {RECORDS.map((r) => (
            <button key={r} aria-pressed={status === r} onClick={() => record(r)}>
              {STATUS_LABEL[r]}
            </button>
          ))}
        </div>
      </section>

      <div className="card">
        <span className="note" style={{ fontWeight: 700 }}>
          풀이
        </span>
        <a href={`/problems/${p.id}`} style={{ fontSize: 15, fontWeight: 700, color: 'var(--blue)' }}>
          손풀이와 정답 보기 →
        </a>
        {p.difficulty !== 'unclassified' && (
          <Link to={`/browse?difficulty=${p.difficulty}&grade=${encodeURIComponent(s?.grade ?? grade)}`} style={{ fontSize: 14 }}>
            같은 {difficultyLabel(p.difficulty)} 더 풀기 →
          </Link>
        )}
      </div>

      {/* 판매는 구석에 조용히. 아직 판매 전이라 안내만 둔다. */}
      <div className="quiet" aria-label="풀이팩 안내">
        <span style={{ display: 'flex', flexDirection: 'column', gap: 2 }}>
          <span className="note" style={{ fontSize: 11 }}>
            이 유형 더 풀기
          </span>
          <b style={{ fontSize: 14 }}>{p.difficulty === 'unclassified' ? '' : difficultyLabel(p.difficulty) + ' '}풀이팩</b>
        </span>
        <span className="note">준비 중</span>
      </div>

      <div style={{ display: 'flex', gap: 10 }}>
        <button className="save-btn" style={{ width: 56, height: 56, borderRadius: 16 }} aria-pressed={!!save?.mine} aria-label={save?.mine ? '저장 취소' : '저장'} onClick={() => saves.toggle(p.id)}>
          <BookmarkIcon filled={!!save?.mine} />
        </button>
        <button className="primary" onClick={() => record('done')} aria-pressed={status === 'done'}>
          {status === 'done' ? '풀었어요 ✓' : '풀었어요'}
        </button>
      </div>
      {toast.node}
    </div>
  );
}
