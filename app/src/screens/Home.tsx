import { useState } from 'react';
import { Link, useNavigate } from 'react-router';
import { DIFFICULTIES, EXAM_GROUPS } from '../lib/exams';
import { GRADES, useGrade } from '../ui';

// 대치동 스킬(기존 정적 페이지)로 바로 가는 링크.
const SKILLS = [
  { href: '/skills/circle-triangle', title: '외접원과 높이 → 두 변의 곱', note: '수능 · 도형' },
  { href: '/skills/lhopital', title: '로피탈, 언제 멈출까', note: '수능 · 미적' },
  { href: '/skills/cubic-ratios', title: '삼차함수 비율 관계', note: '수능 · 수2' },
  { href: '/skills/school', title: '내신용 스킬 모음', note: '내신' },
];

export default function Home() {
  const nav = useNavigate();
  const [grade, setGrade] = useGrade();
  const [q, setQ] = useState('');
  const nextGrade = () => setGrade(GRADES[(GRADES.indexOf(grade as (typeof GRADES)[number]) + 1) % GRADES.length]);

  return (
    <div className="page">
      <div className="row-between">
        <div>
          <div className="eyebrow">대치스킬스</div>
          <h1 className="title">
            막힐 때 꺼내 보는 <span className="hl">기출 백과</span>
          </h1>
        </div>
        <button className="pill" onClick={nextGrade} aria-label={`학년 바꾸기, 지금 ${grade}`}>
          {grade}
        </button>
      </div>

      <form
        className="search"
        role="search"
        onSubmit={(e) => {
          e.preventDefault();
          if (q.trim()) nav(`/browse?q=${encodeURIComponent(q.trim())}&grade=${encodeURIComponent(grade)}`);
        }}
      >
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
          <circle cx="11" cy="11" r="7" />
          <path d="M20 20l-3.5-3.5" />
        </svg>
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="로그함수, 외접원, 수열…" aria-label="기출 검색" enterKeyHint="search" />
      </form>

      <section>
        <div className="section-head">
          <h2>시험별 기출</h2>
        </div>
        <div className="grid3">
          {EXAM_GROUPS.map((g) => (
            <Link key={g.key} to={`/exams/${g.key}`} className={`tile t-${g.tint}`}>
              <b>{g.label}</b>
              <span>{g.note}</span>
            </Link>
          ))}
        </div>
      </section>

      <section>
        <div className="section-head">
          <h2>난이도별 모아보기</h2>
          <span className="note">{grade}</span>
        </div>
        <div className="grid3">
          {DIFFICULTIES.map(([key, label], i) => (
            <Link key={key} to={`/browse?difficulty=${key}&grade=${encodeURIComponent(grade)}`} className={`tile t-${['green', 'yellow', 'pink'][i]}`}>
              <b>{label}</b>
              <span>{['실수 줄이기', '1등급 갈림길', '마지막 한 문제'][i]}</span>
            </Link>
          ))}
        </div>
      </section>

      <section>
        <div className="section-head">
          <h2>대치동 스킬</h2>
          <a className="note" href="/skills">
            전체 보기
          </a>
        </div>
        {SKILLS.map((s) => (
          <a key={s.href} href={s.href} className="list-link">
            <b>{s.title}</b>
            <span className="note">{s.note}</span>
          </a>
        ))}
      </section>
    </div>
  );
}
