# Double Fault - Professional Tennis Scoring System

A comprehensive web-based tennis scoring application built with Ruby on Rails that provides real-time match tracking, instant theme switching, and a professional user interface.

## 🎾 Features

### Core Functionality
- **Real-time Tennis Scoring**: Track points, games, sets, and matches
- **Professional Tennis Rules**: Implements official tennis scoring rules
- **Match Management**: Start, pause, and reset matches
- **Server Tracking**: Automatic server rotation and serving side indication
- **Match History**: View completed matches and winners

### User Experience
- **Instant Theme Switching**: Seamless light/dark mode theme switching
- **Responsive Design**: Works perfectly on desktop, tablet, and mobile devices
- **Modern UI**: Clean, professional interface with smooth transitions
- **Accessibility**: Full keyboard navigation and screen reader support

### Technical Features
- **Real-time Updates**: Uses Turbo for instant page updates
- **Theme Persistence**: User theme preferences saved in cookies
- **Performance Optimized**: Fast loading and smooth interactions
- **Modern Stack**: Built with Rails 7, Tailwind CSS, and Hotwire

## 🚀 Quick Start

### Prerequisites
- Ruby 3.0+
- Rails 7.0+
- Node.js 16+
- PostgreSQL or SQLite3

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd double-fault
   ```

2. **Install dependencies**
   ```bash
   bundle install
   npm install
   ```

3. **Setup database**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Start the server**
   ```bash
   rails server
   ```

5. **Access the application**
   Open your browser and navigate to `http://localhost:3000`

## 📖 Usage Guide

### Starting a Match
1. Navigate to the main page
2. Click "New Match" to start a fresh match
3. Use the scoring buttons to add points to each player
4. The system automatically handles game, set, and match scoring

### Theme Switching
- Click the sun/moon icon in the header to toggle between light and dark themes
- Alternatively, visit the Settings page to select your preferred theme
- Your theme preference is automatically saved

### Match Controls
- **Score Points**: Use the green buttons to add points to each player
- **Reset Match**: Use the red button to reset the current match
- **New Game**: Start a new game within the current set

## 🏗️ Architecture

### Frontend
- **Ruby on Rails 7**: Web framework
- **Tailwind CSS**: Utility-first CSS framework
- **Hotwire**: Turbo and Stimulus for dynamic interactions
- **FontAwesome**: Icon library

### Backend
- **Ruby 3.0+**: Programming language
- **SQLite3/PostgreSQL**: Database
- **Active Record**: ORM
- **Action Cable**: WebSockets for real-time features

### Key Components
- **Tennis Controller**: Handles scoring logic and match state
- **Settings Controller**: Manages theme preferences
- **Theme System**: JavaScript-based instant theme switching
- **Score Engine**: Tennis rules implementation

## 🎯 Tennis Rules Implementation

### Scoring System
- **Points**: 0, 15, 30, 40, Advantage
- **Games**: First to 4 points, win by 2
- **Sets**: First to 6 games, win by 2
- **Match**: Best of 3 sets (first to 2 sets wins)

### Special Rules
- **Tiebreak**: Played at 6-6 in games
- **Advantage**: Win by 2 points after deuce (40-40)
- **Server Rotation**: Alternates every game
- **Serving Side**: Alternates within games

## 🛠️ Development

### Running Tests
```bash
rails test
```

### Code Quality
```bash
rails lint
```

### Security
```bash
rails audit
```

### Database Management
```bash
rails db:migrate
rails db:seed
rails db:reset
```

## 📱 Responsive Design

The application is fully responsive and works seamlessly across:
- **Desktop**: Full-featured experience with large displays
- **Tablet**: Optimized touch interactions and layout
- **Mobile**: Compact interface with essential features

## 🎨 Theme System

### Light Theme
- Clean, bright interface for daytime use
- High contrast for excellent readability
- Professional appearance

### Dark Theme
- Easy on the eyes for low-light environments
- Reduced eye strain during extended use
- Modern, sleek appearance

### Theme Features
- **Instant Switching**: No page reload required
- **Complete Coverage**: All UI elements themed
- **Persistent**: User preference saved automatically
- **Smooth Transitions**: Animated theme changes

## 🔧 Configuration

### Environment Variables
Create a `.env` file for local development:

```env
RAILS_ENV=development
DATABASE_URL=sqlite3:db/development.sqlite3
SECRET_KEY_BASE=your-secret-key
```

### Customization
- **Colors**: Modify `app/assets/stylesheets/application.css`
- **Layout**: Edit `app/views/layouts/application.html.erb`
- **Scoring Rules**: Update `app/models/match.rb`

## 🚀 Deployment

### Production Setup
1. **Set up production database**
   ```bash
   RAILS_ENV=production rails db:migrate
   ```

2. **Precompile assets**
   ```bash
   RAILS_ENV=production rails assets:precompile
   ```

3. **Start production server**
   ```bash
   RAILS_ENV=production rails server -e production
   ```

### Docker Deployment
```bash
docker build -t double-fault .
docker run -p 3000:3000 double-fault
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Check the [User Manual](docs/user_manual.html)
- Review the [FAQ](docs/faq.md)
- Open an issue on GitHub

## 📊 Project Status

- ✅ **Core Scoring**: Complete
- ✅ **Theme System**: Complete
- ✅ **Responsive Design**: Complete
- ✅ **Real-time Updates**: Complete
- 🔄 **Mobile App**: In Progress
- 📋 **Match Statistics**: Planned
- 🔄 **Multi-language Support**: Planned

---

**Double Fault** - Professional Tennis Scoring System

Built with ❤️ using Ruby on Rails
