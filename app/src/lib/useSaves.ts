import { useCallback, useEffect, useState } from 'react';
import { saveCounts, setSaved } from './data';
import { useAuth } from './auth';

type Entry = { count: number; mine: boolean };

// 목록·상세 화면의 저장 수와 내 저장 여부. 누르면 바로 바뀌고, 실패하면 되돌린다.
export function useSaves(ids: string[], notify: (m: string) => void) {
  const { user } = useAuth();
  const [map, setMap] = useState<Map<string, Entry>>(new Map());
  const key = ids.join(',');

  useEffect(() => {
    if (!ids.length) return;
    let alive = true;
    saveCounts(ids).then(
      (m) => alive && setMap(m),
      (e) => console.error(e),
    );
    return () => {
      alive = false;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [key, user?.id]);

  const toggle = useCallback(
    async (id: string) => {
      if (!user) {
        notify('로그인하면 저장할 수 있어요 · 내 정보 탭');
        return;
      }
      const prev = map.get(id) ?? { count: 0, mine: false };
      const next = { count: Math.max(0, prev.count + (prev.mine ? -1 : 1)), mine: !prev.mine };
      setMap((m) => new Map(m).set(id, next));
      try {
        await setSaved(user.id, id, next.mine);
        notify(next.mine ? '내 문제에 저장했어요' : '저장을 취소했어요');
      } catch (e) {
        console.error(e);
        setMap((m) => new Map(m).set(id, prev));
        notify('저장하지 못했어요. 다시 시도해 주세요.');
      }
    },
    [map, user, notify],
  );

  return { get: (id: string) => map.get(id), toggle };
}
