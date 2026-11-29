// Vercel serverless függvény: a nyilvános Supabase beállításokat adja át az oldalnak.
// Állítsd be a Vercel projektben (Settings → Environment Variables):
//   SUPABASE_URL       – pl. https://abcd1234.supabase.co
//   SUPABASE_ANON_KEY  – a publishable (sb_publishable_…) vagy anon kulcs, NEM a secret / service_role!
//   PRIVACY_URL        – opcionális: az Adatkezelési Tájékoztató teljes címe.
//                        Ha nincs megadva: <SUPABASE_URL>/storage/v1/object/public/Data/Adatkezeles.pdf

// A gyakori elírásokat kijavítja: /rest/v1 végződés, záró perjel,
// vagy a dashboard címe (supabase.com/dashboard/project/<azonosító>).
function normalizeUrl(raw) {
  const s = String(raw || '').trim();
  if (!s) return '';
  const dash = s.match(/supabase\.com\/dashboard\/project\/([a-z0-9]+)/i);
  if (dash) return `https://${dash[1]}.supabase.co`;
  if (/^[a-z0-9]{15,}$/i.test(s)) return `https://${s}.supabase.co`; // csak az azonosító
  try {
    return new URL(/^https?:\/\//i.test(s) ? s : `https://${s}`).origin;
  } catch (e) {
    return '';
  }
}

module.exports = (req, res) => {
  const url = normalizeUrl(process.env.SUPABASE_URL);
  const anonKey = String(process.env.SUPABASE_ANON_KEY || '').trim();
  const privacyUrl = String(process.env.PRIVACY_URL || '').trim()
    || (url ? `${url}/storage/v1/object/public/Data/Adatkezeles.pdf` : '');
  res.setHeader('Cache-Control', 'no-store');
  res.status(url && anonKey ? 200 : 500).json({ url, anonKey, privacyUrl });
};
