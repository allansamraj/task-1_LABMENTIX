## SpeakFlow - Quick Start Guide

### Prerequisites
- Node.js 16+
- npm or yarn
- Clerk, Supabase, OpenAI accounts (free tier available)

### 1. Quick Setup (5-10 minutes)

\`\`\`bash
# Clone repository
git clone <repo-url>
cd speech-to-text-saas

# Install dependencies
cd client && npm install && cd ..
cd server && npm install && cd ..
\`\`\`

### 2. Get API Keys

1. **Clerk**: Visit clerk.com → Create App → Copy Publishable & Secret Keys
2. **Supabase**: Visit supabase.com → New Project → Copy URL & Keys
3. **OpenAI**: Visit openai.com → API Keys → Create New Secret Key

### 3. Configure Environment Variables

**Frontend** (`client/src/.env.local`):
\`\`\`
VITE_CLERK_PUBLISHABLE_KEY=pk_test_xxx
VITE_SUPABASE_URL=https://xxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyxxx
VITE_API_URL=http://localhost:3000/api
\`\`\`

**Backend** (`server/.env`):
\`\`\`
PORT=3000
OPENAI_API_KEY=sk-xxx
SUPABASE_URL=https://xxx.supabase.co
SUPABASE_SERVICE_ROLE_KEY=eyxxx
CLERK_SECRET_KEY=sk_test_xxx
CLIENT_URL=http://localhost:5173
NODE_ENV=development
\`\`\`

### 4. Start Development

**Terminal 1**:
\`\`\`bash
cd server
npm run dev
\`\`\`

**Terminal 2**:
\`\`\`bash
cd client
npm run dev
\`\`\`

Visit `http://localhost:5173`

### 5. Create Supabase Table

In Supabase SQL Editor, run:

\`\`\`sql
CREATE TABLE transcriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clerk_user_id TEXT NOT NULL,
  filename TEXT NOT NULL,
  audio_url TEXT,
  transcription_text TEXT NOT NULL,
  duration INTEGER,
  created_at TIMESTAMP DEFAULT NOW()
);

ALTER TABLE transcriptions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users see own transcriptions"
  ON transcriptions FOR SELECT
  USING (clerk_user_id = auth.uid());

CREATE POLICY "Users insert own transcriptions"
  ON transcriptions FOR INSERT
  WITH CHECK (clerk_user_id = auth.uid());

CREATE POLICY "Users delete own transcriptions"
  ON transcriptions FOR DELETE
  USING (clerk_user_id = auth.uid());
\`\`\`

### 6. Deploy

**Frontend to Vercel**:
1. Push to GitHub
2. Connect repo to Vercel
3. Add env variables
4. Deploy

**Backend to Render**:
1. Push to GitHub
2. Create new Web Service on Render
3. Add env variables
4. Deploy

That's it! 🎉
