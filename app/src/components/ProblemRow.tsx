import { Link } from 'react-router';
import type { ProblemCard } from '../lib/data';
import { questionTitle, sectionLabel } from '../lib/exams';
import type { Status } from '../lib/progress';
import { DifficultyTag, SaveButton, StatusTag } from '../ui';

interface Props {
  p: ProblemCard;
  // 시험 목록 안에서는 시험 이름이 이미 위에 있으니 번호를 크게, 아니면 시험 이름을 적는다.
  inSession?: boolean;
  saves?: { count: number; mine: boolean };
  status?: Status;
  onToggleSave?: () => void;
}

export function ProblemRow({ p, inSession, saves, status, onToggleSave }: Props) {
  const q = p.question;
  const heading = inSession
    ? [q && q.section !== 'common' && q.section !== 'math' ? sectionLabel(q.section) : null, p.unit || p.subject].filter(Boolean).join(' · ') || p.title
    : p.session && q
      ? questionTitle(p.session, q)
      : p.title;
  const sub = inSession ? null : [p.subject, p.unit].filter(Boolean).join(' · ');

  return (
    <div className="prow">
      <Link to={`/p/${p.id}`} className="prow-main">
        {inSession && q && <span className="prow-no">{q.question_no}</span>}
        <span className="prow-text">
          <b>{heading}</b>
          {sub && <small>{sub}</small>}
          <span className="tags">
            <DifficultyTag level={p.difficulty} />
            {saves && saves.count > 0 && <span className="tag">저장 {saves.count}</span>}
            {status && <StatusTag status={status} />}
          </span>
        </span>
      </Link>
      {onToggleSave && <SaveButton saved={!!saves?.mine} onToggle={onToggleSave} />}
    </div>
  );
}
