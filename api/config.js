// Vercel serverless függvény: a nyilvános Supabase beállításokat adja át az oldalnak.
// Állítsd be a Vercel projektben (Settings → Environment Variables):
//   SUPABASE_URL       – pl. https://abcd1234.supabase.co
//   SUPABASE_ANON_KEY  – az anon / publishable kulcs (NEM a service_role!)
module.exports = (req, res) => {
  const url = process.env.SUPABASE_URL || '';
  const anonKey = process.env.SUPABASE_ANON_KEY || '';
  res.setHeader('Cache-Control', 'public, max-age=300');
  res.status(url && anonKey ? 200 : 500).json({ url, anonKey });
};
