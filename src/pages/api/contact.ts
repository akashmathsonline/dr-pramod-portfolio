import type { APIRoute } from 'astro';
import { createClient } from '@supabase/supabase-js';

export const POST: APIRoute = async ({ request }) => {
  const url = import.meta.env.PUBLIC_SUPABASE_URL;
  const key = import.meta.env.PUBLIC_SUPABASE_ANON_KEY;

  if (!url || !key) {
    return new Response(
      JSON.stringify({ ok: false, error: 'Database not configured.' }),
      { status: 500, headers: { 'Content-Type': 'application/json' } }
    );
  }

  try {
    const body = await request.json();
    const name = String(body.name || '').trim();
    const email = String(body.email || '').trim();
    const subject = String(body.subject || '').trim();
    const purpose = String(body.purpose || 'other').trim();
    const message = String(body.message || '').trim();

    if (!name || !email || !subject || !message) {
      return new Response(
        JSON.stringify({ ok: false, error: 'Please fill all required fields.' }),
        { status: 400, headers: { 'Content-Type': 'application/json' } }
      );
    }

    const supabase = createClient(url, key);
    const { error } = await supabase
      .from('contact_messages')
      .insert([{ name, email, subject, purpose, message }]);

    if (error) throw error;

    return new Response(
      JSON.stringify({ ok: true }),
      { status: 200, headers: { 'Content-Type': 'application/json' } }
    );
  } catch (err: any) {
    return new Response(
      JSON.stringify({ ok: false, error: err?.message || 'Could not send message.' }),
      { status: 500, headers: { 'Content-Type': 'application/json' } }
    );
  }
};
