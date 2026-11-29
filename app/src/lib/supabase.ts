import { createClient } from '@supabase/supabase-js';

// 공개(publishable) 키. server/public-backend-config.mjs 와 같은 값이다.
const URL = 'https://vxaysykigrocaymtlunz.supabase.co';
const KEY = 'sb_publishable_PKM0X57013qMTIqMZZmgTw_dkS8AQkd';

// 기존 사이트와 같은 저장소 키를 써서, 이미 로그인한 학생은 그대로 로그인 상태가 된다.
export const supabase = createClient(URL, KEY, {
  auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true },
});
