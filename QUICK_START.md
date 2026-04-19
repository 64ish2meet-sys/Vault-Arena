# 🎮 PlayVault - Complete Installation & Usage Guide

## 📋 What You've Got

A **production-ready Game Hosting Web App** with:
- ✅ Modern gaming UI with dark theme
- ✅ Secure admin authentication
- ✅ Game upload system (HTML & ZIP support)
- ✅ Game management dashboard
- ✅ Game browser with search & filtering
- ✅ Fullscreen game player
- ✅ Fully responsive design
- ✅ Clean, modular code
- ✅ Zero dependencies required for frontend
- ✅ Professional animations & transitions

---

## 🚀 Quick Start (3 Steps)

### Step 1: Install Dependencies
```bash
cd "Zombie shooter"
npm install
```

### Step 2: Start Server
```bash
npm start
```

### Step 3: Access App
- **Home Page**: http://localhost:5000
- **Admin Panel**: http://localhost:5000/admin.html
- **Login**: admin / password123

**That's it! Your app is live! 🎉**

---

## 📁 Project Structure

```
Zombie shooter/
├── 📄 package.json              ← Install with: npm install
├── 📄 .env                      ← Configuration
├── 📄 README.md                 ← Full documentation
├── 📄 SETUP_GUIDE.md            ← Detailed setup
├── 📄 SAMPLE_GAME.html          ← Test game (upload this!)
├── 🪟 START_WINDOWS.bat         ← Windows quick start
├── 🐧 START_UNIX.sh             ← macOS/Linux quick start
│
├── 📁 server/                   ← Backend (Node.js)
│   ├── server.js                ← Main server file
│   ├── routes/                  ← API routes
│   ├── controllers/             ← Business logic
│   ├── middleware/              ← JWT auth
│   ├── models/                  ← Game model
│   ├── uploads/                 ← Game files storage
│   └── data/                    ← Game database (games.json)
│
├── 📁 client/                   ← Frontend (HTML/CSS/JS)
│   ├── index.html               ← Home page
│   ├── admin.html               ← Admin panel
│   ├── player.html              ← Game player
│   └── assets/
│       ├── js/
│       │   ├── config.js        ← API & utilities
│       │   ├── main.js          ← Homepage logic
│       │   ├── admin.js         ← Admin logic
│       │   └── player.js        ← Player logic
│       └── styles/
│           ├── main.css         ← Main styles
│           ├── admin.css        ← Admin styles
│           ├── player.css       ← Player styles
│           └── animations.css   ← Animations
```

---

## ⚡ Features Overview

### 🏠 Home Page
- Grid layout of all games
- Search by name/description
- Filter by category
- Game play count display
- Smooth animations
- Fully responsive

### 🎮 Game Player
- Fullscreen game viewing
- Iframe sandboxing
- Game information display
- Play count tracking
- Back to games button

### 👨‍💼 Admin Panel
- **Dashboard**: Statistics and recent uploads
- **Upload**: Drag & drop file upload
- **Manage**: Edit/delete games
- **Statistics**: Track plays and engagement

### 🔐 Security
- JWT authentication
- Protected admin routes
- File type validation
- Path traversal prevention
- Secure file serving

---

## 🎮 How to Upload Games

### Method 1: Single HTML File (Easiest)
1. Create an HTML file with your game code
2. Go to Admin Panel → Upload Game
3. Fill in title, description, category
4. Upload the HTML file
5. Optionally add thumbnail
6. Click Upload!

### Method 2: ZIP Archive
1. Create a folder with your game files
2. Include `index.html` as entry point
3. Add images, sounds, scripts
4. Compress to `.zip`
5. Upload via Admin Panel
6. Done! System auto-extracts it

### Sample Game
- A Block Puzzle game is included: `SAMPLE_GAME.html`
- Upload this to test the system
- Check it out on the home page!

---

## 🔑 Default Credentials

| Field | Value |
|-------|-------|
| **Username** | admin |
| **Password** | password123 |
| **Server Port** | 5000 |

⚠️ **Change these in production!** Edit `.env` file.

---

## 🛠️ API Endpoints

### Authentication
- `POST /api/auth/login` - Login with credentials
- `GET /api/auth/verify` - Verify JWT (admin only)

### Games (Public)
- `GET /api/games` - Get all games
- `GET /api/games/:id` - Get single game
- `POST /api/games/:id/play` - Track plays

### Games (Admin Only)
- `POST /api/games` - Upload game
- `PUT /api/games/:id` - Update game
- `DELETE /api/games/:id` - Delete game

---

## 🎨 UI Customization

### Colors (in CSS)
- Primary: `#6366f1` (Indigo)
- Secondary: `#8b5cf6` (Purple)
- Background: `#0f172a` (Dark)
- Text: `#f1f5f9` (Light)

Edit in `client/assets/styles/main.css` to change colors.

### Branding
- App Name: "PlayVault" (edit in HTML)
- Logo: Emoji 🎮 (change in HTML)
- Tagline: "Discover and play amazing games"

---

## 📱 Responsive Breakpoints

- **Desktop**: 1024px+ (full features)
- **Tablet**: 768px - 1023px (optimized layout)
- **Mobile**: Below 768px (mobile layout)

All pages are fully responsive!

---

## 🔧 Configuration

Edit `.env` to customize:

```env
PORT=5000                           # Server port
NODE_ENV=development                # Environment
JWT_SECRET=your_secure_key          # JWT secret
ADMIN_USERNAME=admin                # Admin username
ADMIN_PASSWORD=password123          # Admin password
MAX_FILE_SIZE=52428800              # Max upload (50MB)
UPLOAD_DIR=./server/uploads         # Upload folder
CLIENT_URL=http://localhost:3000    # Client URL
```

---

## 🚀 Running the App

### Option 1: npm command (All Systems)
```bash
npm start
```

### Option 2: Batch File (Windows Only)
```bash
START_WINDOWS.bat
```

### Option 3: Shell Script (macOS/Linux)
```bash
bash START_UNIX.sh
```

### Option 4: Development Mode (Auto-reload)
```bash
npm run dev
```

---

## 🎯 First Time Setup Checklist

- [ ] Node.js installed (v14+)
- [ ] Dependencies installed: `npm install`
- [ ] Server started: `npm start`
- [ ] Home page loads: http://localhost:5000
- [ ] Admin page loads: http://localhost:5000/admin.html
- [ ] Can login with admin/password123
- [ ] Can upload SAMPLE_GAME.html
- [ ] Game appears on home page
- [ ] Can play the game
- [ ] Dashboard shows statistics

---

## 📊 Database

Games are stored in `server/data/games.json`:
- JSON format (no database required)
- Persists between server restarts
- Auto-created on first upload
- Contains: title, description, category, plays, etc.

---

## 🐛 Troubleshooting

### Server won't start
```bash
# Port 5000 already in use?
# Change PORT in .env or:
npm start -- --port 3001
```

### Can't upload games
- Check file is `.html` or `.zip`
- File must be under 50MB
- Verify `server/uploads` folder exists

### Games not showing
- Clear browser cache
- Hard refresh: Ctrl+Shift+R (Cmd+Shift+R on Mac)
- Check browser console for errors

### Login fails
- Clear localStorage in browser
- Check credentials in `.env`
- Verify JWT_SECRET is set

---

## 🌐 Deployment

### Quick Deploy to Render (Free)
1. Push to GitHub
2. Create Web Service on render.com
3. Connect your repo
4. Set environment variables
5. Deploy!

### Deploy Frontend to Vercel (Free)
1. Deploy `client` folder
2. Update API URLs
3. Done!

### All-in-One on Railway
1. Connect GitHub repo to railway.app
2. Set environment variables
3. Auto-deployed!

---

## 💡 Tips & Tricks

### Create Better Games
- Use fullscreen-friendly layouts
- Optimize images for web
- Test on mobile devices
- Keep files under 10MB
- Use inline CSS/JS when possible

### Performance
- Optimize game images
- Use modern JavaScript (ES6+)
- Minimize CSS
- Consider caching

### Security (Production)
- Change admin credentials
- Use strong JWT_SECRET
- Enable HTTPS
- Validate all inputs
- Regular backups

---

## 📚 Example Game Upload

### Simple Clicker Game
```html
<!DOCTYPE html>
<html>
<head>
    <title>Clicker</title>
    <style>
        body { background: #222; color: white; text-align: center; }
        button { padding: 20px; font-size: 24px; }
    </style>
</head>
<body>
    <h1>Score: <span id="score">0</span></h1>
    <button onclick="score++; document.getElementById('score').innerText = score;">Click!</button>
</body>
</html>
```

Save as `game.html` and upload!

---

## 🎓 Learning Resources

- **JavaScript**: MDN Web Docs
- **HTML5 Games**: Phaser, Babylon.js
- **Node.js**: Official Documentation
- **Express**: expressjs.com

---

## 📞 Support

### Common Issues
1. **Port in use**: Change PORT in `.env`
2. **CORS errors**: Check CLIENT_URL in `.env`
3. **Upload fails**: Check file format and size
4. **Games not loading**: Clear cache, hard refresh

### Debug Mode
Check browser console (F12) and server logs for errors.

---

## 🎉 You're Ready!

Everything is set up and ready to go:

```bash
cd "Zombie shooter"
npm install
npm start
```

Then visit: **http://localhost:5000**

### Next Steps
1. ✅ Upload SAMPLE_GAME.html to test
2. 📝 Create your own game
3. 🎮 Test all features
4. 🚀 Consider deployment
5. 🎨 Customize colors/branding

---

## 📄 Files Included

| File | Purpose |
|------|---------|
| `README.md` | Full documentation |
| `SETUP_GUIDE.md` | Detailed setup instructions |
| `QUICK_START.md` | This file |
| `SAMPLE_GAME.html` | Test game to upload |
| `package.json` | Dependencies list |
| `.env` | Configuration |
| `.gitignore` | Git ignore rules |
| `START_WINDOWS.bat` | Windows quick start |
| `START_UNIX.sh` | macOS/Linux quick start |

---

**Enjoy PlayVault! 🎮🚀**

For more details, check:
- `README.md` - Complete documentation
- `SETUP_GUIDE.md` - Detailed instructions
- `SAMPLE_GAME.html` - Example game code
