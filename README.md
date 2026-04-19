# 🎮 Vault Arena - Game Hosting Platform

A production-style web application that allows admins to upload and manage games for users to play online. Built with modern web technologies and featuring a sleek gaming UI.

## ✨ Features

### User Features
- 🎮 Browse all available games in a grid layout
- 🔍 Search games by name
- 🏷️ Filter games by category
- ▶️ Play games directly in the browser
- 📊 View game statistics and information
- 🎨 Modern dark-themed gaming UI with smooth animations
- 📱 Fully responsive design (mobile, tablet, desktop)

### Admin Features
- 🔐 Secure JWT-based authentication
- 📤 Upload game files (HTML or ZIP format)
- 🖼️ Add custom thumbnails for games
- ✏️ Edit game information
- 🗑️ Delete games
- 📊 View dashboard with statistics
- 📈 Track total plays and recent uploads
- 🎯 Manage game metadata (title, description, category)

### Security Features
- ✅ Protected admin routes with JWT middleware
- 🔒 Secure file upload system
- 🚫 Basic protection against right-click in game frames
- ⚠️ Input validation and file type restrictions
- 🛡️ Path traversal prevention for file serving

## 🛠️ Tech Stack

### Frontend
- **HTML5** - Semantic markup
- **CSS3** - Modern styling with CSS variables and Grid/Flexbox
- **Vanilla JavaScript** - No dependencies, pure JS
- **Responsive Design** - Mobile-first approach

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **JWT** - Authentication tokens
- **Multer** - File upload handling
- **Bcryptjs** - Password hashing
- **Unzipper** - ZIP file extraction

### Storage
- **JSON-based** - Games data stored in JSON files
- **File system** - Game files stored in server directories

## 📁 Project Structure

```
Zombie shooter/
├── client/                          # Frontend files
│   ├── index.html                   # Home page
│   ├── admin.html                   # Admin panel
│   ├── player.html                  # Game player page
│   └── assets/
│       ├── styles/
│       │   ├── main.css             # Main styles
│       │   ├── admin.css            # Admin panel styles
│       │   ├── player.css           # Player styles
│       │   └── animations.css       # Animations
│       └── js/
│           ├── config.js            # API & utility functions
│           ├── main.js              # Homepage logic
│           ├── admin.js             # Admin panel logic
│           └── player.js            # Game player logic
├── server/                          # Backend files
│   ├── server.js                    # Main server file
│   ├── routes/
│   │   ├── auth.js                  # Authentication routes
│   │   └── games.js                 # Game routes
│   ├── controllers/
│   │   ├── authController.js        # Auth logic
│   │   └── gameController.js        # Game logic
│   ├── middleware/
│   │   └── auth.js                  # JWT verification
│   ├── models/
│   │   └── Game.js                  # Game data model
│   ├── uploads/                     # Game files storage
│   └── data/
│       └── games.json               # Games database
├── .env                             # Environment variables
├── package.json                     # Dependencies
├── .gitignore                       # Git ignore rules
└── README.md                        # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- npm (comes with Node.js)

### Installation

1. **Clone or download the project**
   ```bash
   cd "Zombie shooter"
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the server**
   ```bash
   npm start
   ```

The server will start on `http://localhost:5000`

### First Use

1. **Open the application**
   - Home page: `http://localhost:5000`
   - Admin panel: `http://localhost:5000/admin.html`

2. **Login to admin panel**
   - Username: `admin`
   - Password: `password123`

3. **Upload your first game**
   - Go to "Upload Game" section
   - Provide game title, description, and category
   - Upload an HTML game file or ZIP archive
   - Optionally add a thumbnail image
   - Click "Upload Game"

4. **Play a game**
   - Return to home page
   - Click on a game card
   - Click the "PLAY" button
   - Game will load in fullscreen

## 📚 API Endpoints

### Authentication
- `POST /api/auth/login` - Login with credentials
- `GET /api/auth/verify` - Verify JWT token (admin only)

### Games (Public)
- `GET /api/games` - Get all games
- `GET /api/games/:id` - Get single game
- `GET /api/games/file/:gameId/:filePath` - Serve game files
- `POST /api/games/:id/play` - Increment play count

### Games (Admin Only)
- `POST /api/games` - Upload new game
- `PUT /api/games/:id` - Update game info
- `DELETE /api/games/:id` - Delete game

## 🎮 How to Prepare Game Files

### Option 1: Single HTML File
- Create a simple HTML file with embedded CSS and JavaScript
- Upload directly as `.html` file
- Example:
  ```html
  <!DOCTYPE html>
  <html>
  <head>
      <title>My Game</title>
      <style>
          body { background: #333; color: white; }
      </style>
  </head>
  <body>
      <h1>My Game</h1>
      <script>
          // Game code here
      </script>
  </body>
  </html>
  ```

### Option 2: ZIP Archive
- Create a folder with your game files
- Include an `index.html` as the main file
- Add images, sounds, and other assets
- Compress to `.zip`
- Upload the ZIP file
- System automatically extracts and serves it

## 🔐 Security & Authentication

### Default Credentials
- **Username**: `Ishmeetsingh`
- **Password**: `Ishmeet1234`

⚠️ **For production**: 
- Change credentials in `server/controllers/authController.js`
- Use environment variables for sensitive data
- Use HTTPS
- Implement proper database for user management

### JWT Configuration
- Tokens expire in 7 days
- Stored in browser localStorage
- Verified on every admin request

## ⚙️ Configuration

Edit `.env` file to customize:

```env
PORT=5000                           # Server port
NODE_ENV=development                # Environment
JWT_SECRET=your_super_secure_jwt... # JWT secret key
ADMIN_USERNAME=admin                # Admin username
ADMIN_PASSWORD=password123          # Admin password
MAX_FILE_SIZE=52428800              # Max upload size (50MB)
UPLOAD_DIR=./server/uploads         # Upload directory
CLIENT_URL=http://localhost:3000    # Client URL for CORS
```

## 📊 Dashboard Statistics

The admin dashboard displays:
- **Total Games**: Number of uploaded games
- **Total Plays**: Combined play count across all games
- **Recently Added**: Last 3 uploaded games
- Each game shows upload date and play count

## 🎨 UI/UX Design

### Color Scheme
- **Primary**: Indigo (#6366f1)
- **Secondary**: Purple (#8b5cf6)
- **Background**: Dark Slate (#0f172a)
- **Text**: Light text for dark mode

### Design Elements
- Dark theme inspired by modern gaming platforms
- Gradient buttons and accents
- Smooth fade-in animations on page load
- Hover effects on cards and buttons
- Responsive grid layout
- Toast notifications for user feedback

## 📱 Responsive Breakpoints

- **Desktop**: 1024px and above
- **Tablet**: 768px - 1023px
- **Mobile**: Below 768px

## 🐛 Troubleshooting

### Issue: Games not loading
- Check server is running on port 5000
- Verify file paths in console
- Check browser console for errors

### Issue: Upload fails
- Ensure file is .html or .zip
- Check file size (max 50MB)
- Verify server has write permissions to `server/uploads`

### Issue: Admin login not working
- Clear browser localStorage
- Check credentials in `.env`
- Verify JWT_SECRET is set

### Issue: CORS errors
- Check CLIENT_URL in `.env`
- Ensure frontend and backend are on same origin or CORS is configured

## 🚀 Deployment

### Deploy to Render (Backend)
1. Push code to GitHub
2. Create new Web Service on Render
3. Connect GitHub repository
4. Set environment variables
5. Deploy

### Deploy to Vercel (Frontend)
1. Deploy the `client` folder as a static site
2. Configure redirects to backend API

### Deploy to Railway (All-in-one)
1. Push to GitHub
2. Connect repository to Railway
3. Add MongoDB URI if using database
4. Deploy

## 📝 Development

### Run in Development Mode
```bash
npm run dev
```

This uses `nodemon` to auto-restart the server on file changes.

### Modify Styles
- Edit CSS files in `client/assets/styles/`
- Changes reflect immediately on refresh

### Modify API
- Edit routes in `server/routes/`
- Edit controllers in `server/controllers/`
- Restart server with `npm start`

## 📄 License

This project is open source and available under the MIT License.

## 🤝 Contributing

Feel free to fork, modify, and improve this project!

## 💡 Future Features

- [ ] User accounts and favorites system
- [ ] Game rating system
- [ ] Comments and reviews
- [ ] Multiplayer game support
- [ ] Leaderboards
- [ ] In-game achievements
- [ ] Screenshot system
- [ ] Game analytics
- [ ] Mobile app
- [ ] Social sharing

## 📞 Support

For issues or questions:
1. Check the troubleshooting section
2. Review console errors
3. Check server logs

---

**Made with ❤️ for gaming enthusiasts**

🎮 Happy Gaming! 🎮
