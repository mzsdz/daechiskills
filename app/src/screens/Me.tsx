import { useAuth } from '../lib/auth';
import { useGrade, GRADES } from '../ui';

export default function Me() {
  const { user, ready, signIn, signOut } = useAuth();
  const [grade, setGrade] = useGrade();
  const name = (user?.user_metadata?.full_name as string | undefined) || user?.email;

  return (
    <div className="page">
      <div>
        <div className="eyebrow">대치스킬스</div>
        <h1 style={{ fontSize: 34 }}>내 정보</h1>
      </div>

      <div className="card">
        {!ready ? (
          <span className="note">확인 중…</span>
        ) : user ? (
          <>
            <b style={{ fontSize: 16 }}>{name}</b>
            <span className="note">저장과 기록이 이 계정에 모여요.</span>
            <button className="pill" style={{ alignSelf: 'flex-start', marginTop: 4 }} onClick={signOut}>
              로그아웃
            </button>
          </>
        ) : (
          <>
            <b style={{ fontSize: 16 }}>로그인하지 않았어요</b>
            <span className="note">문제를 저장하려면 로그인이 필요해요.</span>
            <button className="primary" style={{ marginTop: 6 }} onClick={signIn}>
              구글로 로그인
            </button>
          </>
        )}
      </div>

      <section>
        <div className="section-head">
          <h2>내 학년</h2>
        </div>
        <div className="chips" role="group" aria-label="학년">
          {GRADES.map((g) => (
            <button key={g} className="chip" aria-pressed={grade === g} onClick={() => setGrade(g)}>
              {g}
            </button>
          ))}
        </div>
      </section>

      <section>
        <div className="section-head">
          <h2>더 보기</h2>
        </div>
        <a className="list-link" href="/skills">
          <b>대치동 스킬</b>
          <span className="note">→</span>
        </a>
        <a className="list-link" href="/concept-reasons">
          <b>공식 증명과 암기</b>
          <span className="note">→</span>
        </a>
        <a className="list-link" href="/exam-downloads">
          <b>시험지 내려받기</b>
          <span className="note">→</span>
        </a>
        {/* 판매 코너는 여기 구석에. */}
        <div className="list-link">
          <b>풀이팩</b>
          <span className="note">준비 중</span>
        </div>
        <a className="list-link" href="/">
          <b>이전 버전 사이트</b>
          <span className="note">→</span>
        </a>
      </section>

      <p className="note" style={{ display: 'flex', gap: 12 }}>
        <a href="/privacy">개인정보처리방침</a>
        <a href="/terms">이용약관</a>
      </p>
    </div>
  );
}
