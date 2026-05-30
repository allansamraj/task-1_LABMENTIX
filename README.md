# SpeakFlow - AI Speech-to-Text SaaS Platform

A production-ready, full-stack SaaS application for converting speech to text using AI-powered technology. Built with modern web technologies and cloud services.

![React](https://img.shields.io/badge/React-18.2-blue?logo=react)
![Node.js](https://img.shields.io/badge/Node.js-ES6%2B-green?logo=nodedotjs)
![Vite](https://img.shields.io/badge/Vite-5.0-purple?logo=vite)
![Supabase](https://img.shields.io/badge/Supabase-Database-green?logo=supabase)
![Clerk](https://img.shields.io/badge/Clerk-Auth-yellow)
![OpenAI](https://img.shields.io/badge/OpenAI-Whisper-black?logo=openai)

## 🚀 Features

### Core Functionality
- **Audio Upload**: Drag-and-drop or click to upload audio files (MP3, WAV, WebM, M4A)
- **Voice Recording**: Record directly from browser microphone with real-time visualization
- **AI Transcription**: Convert speech to text using OpenAI Whisper API
- **Transcription Management**: Search, save, and delete transcriptions
- **Download**: Export transcriptions as TXT files
- **Copy**: Quickly copy transcriptions to clipboard

### User Experience
- **Real-time Recording**: Live waveform animation during recording
- **Pause/Resume**: Full control over recording process
- **Audio Preview**: Listen to recorded audio before processing
- **Beautiful UI**: Modern glassmorphism design with smooth animations
- **Dark Mode**: Professional dark theme support
- **Mobile Responsive**: Works seamlessly on all devices

### Authentication & Security
- **Clerk Integration**: Secure authentication with OAuth support
- **Session Persistence**: Automatic user session management
- **Protected Routes**: Dashboard access only for authenticated users
- **Data Privacy**: Row-Level Security (RLS) on Supabase

### Performance
- **Fast Transcription**: Processes audio quickly with OpenAI API
- **Optimized Loading**: Skeleton loading states and smooth transitions
- **Error Handling**: Comprehensive error messages and retry logic
- **Scalable Architecture**: Production-ready backend infrastructure

## 🛠️ Tech Stack

### Frontend
- **React 18.2**: Modern UI library
- **Vite 5.0**: Lightning-fast build tool
- **Tailwind CSS 3.3**: Utility-first styling
- **Framer Motion 10.16**: Premium animations
- **Lucide React 0.292**: Icon library
- **React Router DOM 6.20**: Client-side routing
- **Clerk React 4.30**: Authentication
- **Supabase JS 2.38**: Database client
- **React Hot Toast 2.4**: Toast notifications
- **Axios 1.6**: HTTP client

### Backend
- **Node.js**: Runtime environment
- **Express.js 4.18**: Web framework
- **Multer 1.4**: File upload handling
- **OpenAI SDK**: Whisper API integration
- **Supabase JS**: Database client
- **CORS 2.8**: Cross-origin resource sharing
- **Dotenv 16.3**: Environment variables

### Database & Storage
- **Supabase**: PostgreSQL database + S3-compatible storage
- **Row-Level Security**: Database-level access control

### Authentication
- **Clerk**: User authentication and management

### AI/ML
- **OpenAI Whisper API**: Speech-to-text conversion

### Deployment
- **Vercel**: Frontend hosting
- **Render**: Backend hosting

## 📋 Prerequisites

Before you begin, ensure you have:
- Node.js 16+ and npm/yarn
- Git
- Accounts for: Clerk, Supabase, OpenAI

## 🔧 Setup Instructions

### 1. Clerk Setup

1. Go to [clerk.com](https://clerk.com) and create an account
2. Create a new application
3. Get your **Publishable Key** and **Secret Key**
4. Enable authentication methods (Email, Google OAuth recommended)

### 2. Supabase Setup

1. Go to [supabase.com](https://supabase.com) and create an account
2. Create a new project
3. Get your **Project URL** and **Anon Key**
4. Go to SQL Editor and run:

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

-- Enable Row-Level Security
ALTER TABLE transcriptions ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can only view their own transcriptions"
  ON transcriptions
  FOR SELECT
  USING (clerk_user_id = auth.uid());

CREATE POLICY "Users can insert their own transcriptions"
  ON transcriptions
  FOR INSERT
  WITH CHECK (clerk_user_id = auth.uid());

CREATE POLICY "Users can delete their own transcriptions"
  ON transcriptions
  FOR DELETE
  USING (clerk_user_id = auth.uid());
\`\`\`

5. Create Storage bucket:
   - Name: `audio-files`
   - Public access: No

### 3. OpenAI Setup

1. Go to [openai.com](https://openai.com) and create an account
2. Navigate to API keys
3. Create a new secret key
4. Keep it safe - you'll need it for backend configuration

### 4. Clone & Install

\`\`\`bash
# Clone the repository
git clone <repository-url>
cd speech-to-text-saas

# Frontend setup
cd client
npm install

# Backend setup
cd ../server
npm install
\`\`\`

### 5. Environment Variables

#### Frontend (\`client/src/.env.local\`)
\`\`\`
VITE_CLERK_PUBLISHABLE_KEY=your_clerk_publishable_key_here
VITE_SUPABASE_URL=your_supabase_url_here
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key_here
VITE_API_URL=http://localhost:3000/api
\`\`\`

#### Backend (\`server/.env\`)
\`\`\`
PORT=3000
NODE_ENV=development
OPENAI_API_KEY=your_openai_api_key_here
SUPABASE_URL=your_supabase_url_here
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key_here
CLERK_SECRET_KEY=your_clerk_secret_key_here
CLIENT_URL=http://localhost:5173
\`\`\`

## 🏃 Running Locally

### Terminal 1 - Backend
\`\`\`bash
cd server
npm run dev
# Server running on http://localhost:3000
\`\`\`

### Terminal 2 - Frontend
\`\`\`bash
cd client
npm run dev
# Frontend running on http://localhost:5173
\`\`\`

Visit `http://localhost:5173` in your browser!

## 📁 Project Structure

\`\`\`
speech-to-text-saas/
├── client/
│   ├── public/
│   ├── src/
│   │   ├── components/          # Reusable React components
│   │   │   ├── Navbar.jsx
│   │   │   ├── Sidebar.jsx
│   │   │   ├── UploadBox.jsx
│   │   │   ├── AudioRecorder.jsx
│   │   │   ├── TranscriptionCard.jsx
│   │   │   ├── SearchBar.jsx
│   │   │   ├── EmptyState.jsx
│   │   │   └── Loader.jsx
│   │   ├── pages/               # Page components
│   │   │   ├── Home.jsx
│   │   │   ├── Dashboard.jsx
│   │   │   └── NotFound.jsx
│   │   ├── services/            # API services
│   │   │   ├── transcribeService.js
│   │   │   └── supabaseService.js
│   │   ├── utils/               # Utility functions
│   │   │   └── helpers.js
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── index.css
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   ├── postcss.config.js
│   ├── vercel.json
│   └── index.html
├── server/
│   ├── routes/                  # API routes
│   │   └── transcription.js
│   ├── controllers/             # Route controllers
│   │   └── transcriptionController.js
│   ├── middleware/              # Express middleware
│   │   ├── errorHandler.js
│   │   ├── validateAudioFile.js
│   │   └── auth.js
│   ├── utils/                   # Utility functions
│   │   └── supabase.js
│   ├── uploads/                 # Temporary upload storage
│   ├── package.json
│   ├── server.js
│   ├── render.yaml
│   └── .env.example
└── README.md
\`\`\`

## 🚀 Deployment

### Deploy Frontend to Vercel

1. Push code to GitHub
2. Go to [vercel.com](https://vercel.com) and sign in
3. Click "New Project"
4. Import your GitHub repository
5. Configure environment variables in Vercel dashboard
6. Deploy!

**Environment Variables for Vercel:**
- \`VITE_CLERK_PUBLISHABLE_KEY\`
- \`VITE_SUPABASE_URL\`
- \`VITE_SUPABASE_ANON_KEY\`
- \`VITE_API_URL\` (your deployed backend URL)

### Deploy Backend to Render

1. Go to [render.com](https://render.com) and sign in
2. Create new "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Language**: Node
   - **Build Command**: \`npm install\`
   - **Start Command**: \`npm start\`
5. Add environment variables in Render dashboard
6. Deploy!

**Environment Variables for Render:**
- \`NODE_ENV\`: `production`
- \`PORT\`: `3000`
- \`OPENAI_API_KEY\`
- \`SUPABASE_URL\`
- \`SUPABASE_SERVICE_ROLE_KEY\`
- \`CLERK_SECRET_KEY\`
- \`CLIENT_URL\` (your Vercel deployment URL)

## 📚 API Documentation

### POST /api/transcribe
Transcribe audio file using OpenAI Whisper

**Request:**
\`\`\`
Content-Type: multipart/form-data

audio: (binary file)
userId: (string)
\`\`\`

**Response:**
\`\`\`json
{
  "success": true,
  "transcription": {
    "id": "uuid",
    "clerk_user_id": "user_id",
    "filename": "audio.mp3",
    "audio_url": "...",
    "transcription_text": "...",
    "duration": 120,
    "created_at": "2024-01-01T12:00:00Z"
  }
}
\`\`\`

### GET /api/history
Get user's transcription history

**Headers:**
\`\`\`
Authorization: Bearer <token>
\`\`\`

**Response:**
\`\`\`json
{
  "transcriptions": [...]
}
\`\`\`

### DELETE /api/history/:id
Delete specific transcription

**Headers:**
\`\`\`
Authorization: Bearer <token>
\`\`\`

**Response:**
\`\`\`json
{
  "success": true
}
\`\`\`

## 🔐 Security

- All API endpoints authenticated with Clerk tokens
- Audio files encrypted in transit
- Row-Level Security on database
- Environment variables never exposed
- CORS configured for frontend domain only
- File validation on both client and server

## ⚙️ Configuration

### Audio Format Support
- MP3 (audio/mpeg)
- WAV (audio/wav)
- WebM (audio/webm)
- M4A (audio/mp4)

### File Size Limit
- Maximum: 25MB per file
- Validated on server

### Supported Languages
- OpenAI Whisper supports 99+ languages automatically

## 🐛 Troubleshooting

### Issue: "Missing Clerk credentials"
**Solution**: Ensure \`VITE_CLERK_PUBLISHABLE_KEY\` is set in frontend .env

### Issue: "Supabase connection failed"
**Solution**: Verify \`SUPABASE_URL\` and \`SUPABASE_SERVICE_ROLE_KEY\` in backend .env

### Issue: "OpenAI API error"
**Solution**: Check API key validity and account credit balance

### Issue: "File upload fails"
**Solution**: Check file size (max 25MB) and supported format

### Issue: "CORS errors"
**Solution**: Ensure \`CLIENT_URL\` in backend matches your frontend URL

## 📈 Future Improvements

- [ ] Audio file compression before upload
- [ ] Batch transcription processing
- [ ] User subscription tiers
- [ ] Advanced search with filters
- [ ] Transcription export as PDF
- [ ] AI-generated summaries
- [ ] Multi-language support UI
- [ ] Collaborative transcription sharing
- [ ] Real-time collaboration
- [ ] Advanced analytics dashboard
- [ ] API rate limiting
- [ ] Redis caching layer
- [ ] Mobile app (React Native)
- [ ] Webhook notifications
- [ ] Bulk upload feature

## 📝 License

MIT License - feel free to use this project for personal or commercial use.

## 🤝 Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

## 📞 Support

For support, email support@speakflow.com or open an issue on GitHub.

---

**Built with ❤️ for developers who love clean code and beautiful UX**
