# 🚀 PlayVault Setup Guide

Complete step-by-step instructions to get PlayVault running locally.

## Step 1: Prerequisites

Before starting, ensure you have:
- **Node.js** (v14+) - [Download](https://nodejs.org/)
- **npm** (comes with Node.js)
- A text editor or IDE (VS Code recommended)
- Git (optional)

### Verify Installation
```bash
node --version  # Should show v14 or higher
npm --version   # Should show npm version
```

## Step 2: Install Dependencies

Navigate to the project folder and install all packages:

```bash
cd "Zombie shooter"
npm install
```

This will install:
- express (web framework)
- cors (cross-origin requests)
- multer (file uploads)
- jsonwebtoken (authentication)
- bcryptjs (password hashing)
- unzipper (ZIP extraction)

## Step 3: Configure Environment

The `.env` file is already configured with default values:

```env
PORT=5000
NODE_ENV=development
JWT_SECRET=your_super_secure_jwt_secret_key_change_this_in_production
ADMIN_USERNAME=admin
ADMIN_PASSWORD=password123
MAX_FILE_SIZE=52428800
UPLOAD_DIR=./server/uploads
CLIENT_URL=http://localhost:3000
```

**For production**, change these values:
- `JWT_SECRET` - Generate a strong random string
- `ADMIN_PASSWORD` - Change to a secure password

## Step 4: Start the Server

Run the server with:

```bash
npm start
```

You should see:
```
🎮 Game Hosting Platform is running on http://localhost:5000
📊 Admin Panel: http://localhost:5000/admin.html
🎯 Login credentials: admin / password123
```

## Step 5: Access the Application

### Home Page (Users)
- Open browser and go to: `http://localhost:5000`
- Browse available games
- Search and filter by category
- Click a game card to play

### Admin Panel
- Go to: `http://localhost:5000/admin.html`
- Login with:
  - Username: `admin`
  - Password: `password123`
- Access dashboard, upload games, manage uploads

## Step 6: Upload Your First Game

### Option A: Upload Sample Game
1. Go to Admin Panel
2. Click "Upload Game"
3. Fill in:
   - **Title**: Block Puzzle
   - **Description**: Click blocks to score points!
   - **Category**: Arcade
4. Click file upload → Select `SAMPLE_GAME.html`
5. Click "Upload Game"
6. Go to home page → Find your game → Play!

### Option B: Create Your Own Game
1. Create an `index.html` file with your game code
2. Upload via admin panel
3. Optionally add a thumbnail image
4. Game will be live immediately

### Option C: Upload ZIP Archive
1. Create a folder with your game files
2. Include `index.html` as the main entry point
3. Add images, sounds, scripts as needed
4. Compress folder to `.zip`
5. Upload ZIP via admin panel
6. System automatically extracts and serves it

## Step 7: Manage Games

### Edit Game Info
1. Go to Admin → Manage Games
2. Click "Edit" on any game
3. Update title/description
4. Changes save immediately

### Delete Game
1. Go to Admin → Manage Games
2. Click "Delete" on any game
3. Confirm deletion
4. Game removed from all listings

### View Statistics
1. Dashboard shows:
   - Total games uploaded
   - Total plays across all games
   - Recently added games
   - Play counts per game

## 🎮 Game Development Tips

### Create a Simple HTML Game

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Game</title>
    <style>
        body {
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: #333;
            color: white;
            font-family: Arial;
        }
        #game {
            text-align: center;
        }
    </style>
</head>
<body>
    <div id="game">
        <h1>Welcome to My Game!</h1>
        <p>Score: <span id="score">0</span></p>
        <button onclick="addScore()">Click Me!</button>
    </div>

    <script>
        let score = 0;
        function addScore() {
            score++;
            document.getElementById('score').textContent = score;
        }
    </script>
</body>
</html>
```

### Best Practices
- Use fullscreen-friendly layouts
- Avoid external CDNs (use inline styles/scripts)
- Test on different screen sizes
- Optimize images for web
- Keep games responsive
- Use localStorage for game data
- Avoid pop-ups (they may be blocked)

## 🔧 Development Mode

For active development with auto-reload:

```bash
npm run dev
```

This uses `nodemon` to restart the server on file changes.

## 📂 Directory Structure Reference

```
Zombie shooter/
├── server/
│   ├── server.js                 # Main server entry point
│   ├── routes/                   # API route handlers
│   ├── controllers/              # Business logic
│   ├── middleware/               # Auth middleware
│   ├── models/                   # Data models
│   ├── uploads/                  # Game files directory
│   └── data/
│       └── games.json            # Games database
├── client/
│   ├── index.html                # Home page
│   ├── admin.html                # Admin panel
│   ├── player.html               # Game player
│   └── assets/
│       ├── js/                   # JavaScript files
│       └── styles/               # CSS files
└── package.json                  # Dependencies
```

## 🔐 Security Checklist

### Local Development
- ✅ Default credentials work for testing
- ✅ JWT tokens expire in 7 days
- ✅ File uploads validated

### Before Going Live
- [ ] Change admin credentials
- [ ] Generate strong JWT_SECRET
- [ ] Use HTTPS
- [ ] Implement database
- [ ] Add rate limiting
- [ ] Validate file contents
- [ ] Set up CORS properly
- [ ] Use environment variables
- [ ] Add logging
- [ ] Regular backups

## 📊 API Testing

### Test Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password123"}'
```

### Get All Games
```bash
curl http://localhost:5000/api/games
```

### Upload Game (requires token)
```bash
TOKEN="your_jwt_token_here"
curl -X POST http://localhost:5000/api/games \
  -H "Authorization: Bearer $TOKEN" \
  -F "gameFile=@game.html" \
  -F "title=My Game" \
  -F "description=My awesome game" \
  -F "category=arcade"
```

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Change port in .env
PORT=3001
# Or kill process using port 5000
lsof -ti:5000 | xargs kill -9  # macOS/Linux
netstat -ano | findstr :5000   # Windows
```

### Upload Fails
- Check file size (max 50MB)
- Ensure file is `.html` or `.zip`
- Verify `server/uploads` folder exists
- Check file permissions

### Games Not Loading
- Verify game file exists in uploads
- Check browser console for errors
- Clear browser cache
- Check server logs for errors

### CORS Errors
- Update `CLIENT_URL` in `.env`
- Make sure frontend and backend URLs match
- Restart server after changes

### Can't Login
- Clear browser storage (localStorage)
- Verify credentials in `.env`
- Restart server
- Check JWT_SECRET is set

## 🚀 Deployment

### Deploy Backend to Render

1. Push code to GitHub
2. Create new Web Service on [Render](https://render.com)
3. Connect GitHub repo
4. Set environment variables
5. Deploy with `npm start`

### Deploy Frontend to Vercel

1. Use Vercel CLI: `npm i -g vercel`
2. Run: `vercel`
3. Select client folder
4. Update API URLs in config
5. Deploy

### All-in-One with Railway

1. Push to GitHub
2. Connect repo to [Railway](https://railway.app)
3. Set environment variables
4. Deploy automatically

## 📝 Common Commands

```bash
# Start server
npm start

# Development mode (auto-reload)
npm run dev

# View package info
npm list

# Clear node_modules
rm -rf node_modules
npm install

# Check for security issues
npm audit

# Update dependencies
npm update
```

## 🎓 Learning Resources

- [Node.js Docs](https://nodejs.org/en/docs/)
- [Express.js Guide](https://expressjs.com/)
- [JavaScript MDN](https://developer.mozilla.org/en-US/docs/Web/JavaScript/)
- [HTML5 Games](https://www.html5rocks.com/en/tutorials/games/)

## ✅ Verification Checklist

- [ ] Node.js installed
- [ ] Dependencies installed (`npm install`)
- [ ] Server starts without errors (`npm start`)
- [ ] Can access home page
- [ ] Can login to admin panel
- [ ] Can upload a game
- [ ] Can play a game
- [ ] Dashboard shows statistics
- [ ] Search and filters work
- [ ] Responsive on mobile

## 💡 Next Steps

After setup:
1. Upload a few test games
2. Test all features (search, filter, play)
3. Test admin functions (edit, delete)
4. Optimize images for web
5. Consider deployment options
6. Implement user accounts (future)
7. Add more game categories
8. Create game competitions

## 📞 Quick Reference

| Task | Command |
|------|---------|
| Start Server | `npm start` |
| Dev Mode | `npm run dev` |
| Home Page | `http://localhost:5000` |
| Admin Panel | `http://localhost:5000/admin.html` |
| Default User | `admin` |
| Default Pass | `password123` |

---

**Ready to launch PlayVault? You're all set! 🚀**

If you encounter any issues, check the troubleshooting section or review the main README.md file.
