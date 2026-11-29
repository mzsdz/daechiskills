import { useCallback, useEffect, useState, type DependencyList } from 'react';
import { NavLink, useNavigate } from 'react-router';
import { difficultyLabel, type Difficulty } from './lib/exams';
import type { Status } from './lib/progress';

// 비동기 데이터를 읽는 작은 훅. 다시 불러오기(reload)를 함께 돌려준다.
export function useAsync<T>(fn: () => Promise<T>, deps: DependencyList) {
  const [state, setState] = useState<{ data?: T; error?: unknown; loading: boolean }>({ loading: true });
  const [tick, setTick] = useState(0);
  useEffect(() => {
    let alive = true;
    setState((s) => ({ ...s, loading: true, error: undefined }));
    fn().then(
      (data) => alive && setState({ data, loading: false }),
      (error) => {
        console.error(error);
        if (alive) setState({ error, loading: false });
      },
    );
    return () => {
      alive = false;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [...deps, tick]);
  const reload = useCallback(() => setTick((t) => t + 1), []);
  return { ...state, reload };
}

let toastTimer: number | undefined;
export function useToast() {
  const [msg, setMsg] = useState<string | null>(null);
  const show = useCallback((m: string) => {
    setMsg(m);
    window.clearTimeout(toastTimer);
    toastTimer = window.setTimeout(() => setMsg(null), 2200);
  }, []);
  const node = msg ? (
    <div className="toast" role="status">
      {msg}
    </div>
  ) : null;
  return { show, node };
}

export const GRADES = ['고1', '고2', '고3'] as const;
export function useGrade(): [string, (g: string) => void] {
  const [g, setG] = useState(() => {
    try {
      return localStorage.getItem('daechi-grade') || '고3';
    } catch {
      return '고3';
    }
  });
  return [
    g,
    (v: string) => {
      setG(v);
      try {
        localStorage.setItem('daechi-grade', v);
      } catch {
        /* 무시 */
      }
    },
  ];
}

export function DifficultyTag({ level }: { level: Difficulty }) {
  return <span className={`tag d-${level}`}>{difficultyLabel(level)}</span>;
}

export const STATUS_LABEL: Record<Status, string> = { done: '풀었음', wrong: '오답', pass: '패스' };
export function StatusTag({ status }: { status: Status }) {
  return <span className={`tag s-${status}`}>{STATUS_LABEL[status]}</span>;
}

export function BookmarkIcon({ filled }: { filled?: boolean }) {
  return (
    <svg width="18" height="18" viewBox="0 0 24 24" fill={filled ? 'currentColor' : 'none'} stroke="currentColor" strokeWidth="2" aria-hidden="true">
      <path d="M6 3h12v18l-6-4-6 4z" />
    </svg>
  );
}

export function SaveButton({ saved, onToggle, size = 44 }: { saved: boolean; onToggle: () => void; size?: number }) {
  return (
    <button className="save-btn" style={{ width: size, height: size }} aria-pressed={saved} aria-label={saved ? '저장 취소' : '저장'} onClick={onToggle}>
      <BookmarkIcon filled={saved} />
    </button>
  );
}

export function BackButton({ fallback = '/' }: { fallback?: string }) {
  const nav = useNavigate();
  return (
    <button className="back" aria-label="뒤로" onClick={() => (history.length > 1 ? nav(-1) : nav(fallback))}>
      <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.2" aria-hidden="true">
        <path d="M15 5l-7 7 7 7" />
      </svg>
    </button>
  );
}

export function LoadState({ loading, error, empty, onRetry }: { loading?: boolean; error?: unknown; empty?: string | false; onRetry?: () => void }) {
  if (loading) return <p className="state">불러오는 중이에요…</p>;
  if (error)
    return (
      <p className="state">
        불러오지 못했어요.{' '}
        {onRetry && (
          <button className="pill" onClick={onRetry}>
            다시 시도
          </button>
        )}
      </p>
    );
  if (empty) return <p className="state">{empty}</p>;
  return null;
}

const TABS = [
  { to: '/mine', label: '내 문제', icon: <path d="M6 3h12v18l-6-4-6 4z" /> },
  { to: '/', label: '기출', icon: <path d="M4 5h7v14H4zM13 5h7v14h-7z" />, end: true },
  { href: '/skills', label: '스킬', icon: <path d="M12 3l2.6 5.6 6 .7-4.5 4.1 1.2 6L12 16.5 6.7 19.4l1.2-6L3.4 9.3l6-.7z" /> },
  {
    to: '/me',
    label: '내 정보',
    icon: (
      <>
        <circle cx="12" cy="8" r="4" />
        <path d="M4 21c1.5-4 4.5-6 8-6s6.5 2 8 6" />
      </>
    ),
  },
];

export function TabBar() {
  return (
    <div className="tabbar">
      <nav aria-label="하단 메뉴">
        {TABS.map((t) => {
          const svg = (
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
              {t.icon}
            </svg>
          );
          return t.href ? (
            <a key={t.label} href={t.href}>
              {svg}
              {t.label}
            </a>
          ) : (
            <NavLink key={t.label} to={t.to!} end={t.end} className={({ isActive }) => (isActive ? 'active' : '')}>
              {svg}
              {t.label}
            </NavLink>
          );
        })}
      </nav>
    </div>
  );
}
