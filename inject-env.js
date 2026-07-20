const fs = require('fs');
const path = require('path');

const indexPath = path.join(__dirname, 'index.html');

if (fs.existsSync(indexPath)) {
  let content = fs.readFileSync(indexPath, 'utf8');

  // Replace placeholders with real Netlify environment variables
  const supabaseUrl = process.env.SUPABASE_URL || '';
  const supabaseAnonKey = process.env.SUPABASE_ANON_KEY || '';

  // Simple string replacements for placeholders
  content = content.replace(/___SUPABASE_URL_PLACEHOLDER___/g, supabaseUrl);
  content = content.replace(/___SUPABASE_ANON_KEY_PLACEHOLDER___/g, supabaseAnonKey);

  fs.writeFileSync(indexPath, content, 'utf8');
  console.log('🟢 [Netlify Build] Successfully injected SUPABASE_URL and SUPABASE_ANON_KEY into index.html!');
} else {
  console.error('🔴 [Netlify Build Error] index.html not found for environment variable injection.');
}
