import type { APIRoute } from 'astro';
import { createClient } from '@supabase/supabase-js';

export const GET: APIRoute = async ({ request }) => {
  const cronSecret = import.meta.env.CRON_SECRET;
  if (cronSecret) {
    const authHeader = request.headers.get('authorization');
    if (authHeader !== `Bearer ${cronSecret}`) {
      return new Response(JSON.stringify({ ok: false, error: 'Unauthorized' }), {
        status: 401,
        headers: { 'Content-Type': 'application/json' },
      });
    }
  }

  const url = import.meta.env.PUBLIC_SUPABASE_URL;
  const key = import.meta.env.PUBLIC_SUPABASE_ANON_KEY;

  if (!url || !key) {
    return new Response(
      JSON.stringify({ ok: false, message: 'Supabase env vars not configured yet.' }),
      { status: 200, headers: { 'Content-Type': 'application/json' } }
    );
  }

  try {
    const supabase = createClient(url, key);
    const { data, error } = await supabase
      .from('site_settings')
      .select('id, updated_at')
      .limit(1);

    if (error) throw error;

    return new Response(
      JSON.stringify({
        ok: true,
        pingedAt: new Date().toISOString(),
        rows: data?.length ?? 0,
      }),
      { status: 200, headers: { 'Content-Type': 'application/json' } }
    );
  } catch (err: any) {
    return new Response(
      JSON.stringify({ ok: false, error: err?.message || 'Ping failed' }),
      { status: 500, headers: { 'Content-Type': 'application/json' } }
    );
  }
};
