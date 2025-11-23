# 🔐 Hkeylogger - Advanced Keylogger System

<div align="center">

![Version](https://img.shields.io/badge/version-1.0-blue)
![Python](https://img.shields.io/badge/python-3.8+-green)
![Platform](https://img.shields.io/badge/platform-Windows-lightgrey)
![License](https://img.shields.io/badge/license-Educational-red)

**A professional keylogger application with a modern dark-themed GUI interface**

*Built with Python • Features Batman Arkham-style dark theme*

[Features](#-features) • [Installation](#-installation) • [Usage](#-usage) • [Screenshots](#-screenshots) • [Disclaimer](#-disclaimer)

</div>

---

## 📋 Table of Contents

- [Features](#-features)
- [Installation](#-installation)
- [Usage](#-usage)
- [Building the Executable](#-building-the-executable)
- [Features Explained](#-features-explained)
- [Troubleshooting](#-troubleshooting)
- [Disclaimer](#-disclaimer)

---

## ✨ Features

### 🎯 Core Functionality
- **Real-time Keystroke Monitoring** - Capture and display keystrokes instantly
- **Application Tracking** - See which application each keystroke was typed in
- **Advanced Statistics** - Track keys pressed, session time, and application usage
- **Search & Filter** - Search logs by key or application name
- **Export Functionality** - Export logs to readable text files
- **Persistent Storage** - Logs saved in JSON format

### 🎨 User Interface
- **Dark Batman Arkham Theme** - Modern dark interface with orange/gold accents
- **Real-time Updates** - Instant display of keystrokes (no buffering)
- **Application Statistics Panel** - View top applications by keystroke count
- **Scrollable Log Display** - Easy navigation through captured logs
- **Responsive Layout** - Optimized for 1200x950 window size

### 🔒 Stealth Features (Educational)
- **Stealth Mode** - Hide window and run in background
- **System Tray Integration** - Access app from system tray when hidden
- **Multiple Exit Methods**:
  - Global hotkey: `Ctrl+Shift+E`
  - System tray menu
  - File trigger: `exit_stealth.trigger`
  - Batch script: `EXIT_STEALTH.bat`
- **Startup Integration** - Optional Windows startup registration

### 🚀 Technical Features
- **Standalone Executable** - Runs on any Windows PC without Python
- **Auto-Installation** - Automatically installs missing dependencies
- **Error Handling** - Graceful error handling throughout
- **Cross-Platform Ready** - Windows API integration

---

## 📦 Installation

### Prerequisites
- **Windows 10/11**
- **Python 3.8+** (only needed for building, not for running the exe)

### Quick Start

#### Option 1: Run from Source
```bash
# Clone the repository
git clone https://github.com/yourusername/Hkeylogger.git
cd Hkeylogger

# Install dependencies
pip install -r requirements.txt

# Run the application
python Hkl.py
```

#### Option 2: Use Pre-built Executable
1. Download `Hkeylogger.exe` from the [Releases](https://github.com/yourusername/Hkeylogger/releases) page
2. Double-click to run (no installation needed)

---

## 🎮 Usage

### Basic Usage

1. **Start the Application**
   - Run `python Hkl.py` or double-click `Hkeylogger.exe`
   - The dark-themed GUI will open

2. **Start Logging**
   - Click the **"START LOGGING"** button
   - Begin typing - keystrokes will appear instantly in the log display
   - Each keystroke shows: `[timestamp] [application] key`

3. **View Statistics**
   - Watch real-time statistics update:
     - Total keys pressed
     - Session time
     - Current active application
     - Top applications by usage

4. **Manage Logs**
   - **Search**: Click "SEARCH LOGS" to find specific keys or applications
   - **Export**: Click "EXPORT LOGS" to save logs to a text file
   - **Clear**: Click "CLEAR LOGS" to delete all stored logs (with confirmation)

### Stealth Mode (Educational)

1. **Enable Stealth Mode**
   - Click the **"STEALTH MODE"** button
   - Confirm the dialog
   - Window will hide and app runs in background

2. **Exit Stealth Mode** (Choose one method):
   - **Method 1**: Press `Ctrl+Shift+E` anywhere
   - **Method 2**: Right-click the system tray icon → ">>> EXIT STEALTH MODE <<<"
   - **Method 3**: Run `EXIT_STEALTH.bat` in the app folder
   - **Method 4**: Create a file named `exit_stealth.trigger` in the app folder

---

## 🔨 Building the Executable

### Method 1: Using the Build Script (Recommended)

1. Make sure Python 3.8+ is installed
2. Double-click `build_exe.bat`
3. Wait 2-5 minutes for the build to complete
4. Find `Hkeylogger.exe` in the `dist` folder

### Method 2: Manual Build

```bash
# Install PyInstaller
pip install pyinstaller

# Build the executable
pyinstaller --onefile --windowed --name=Hkeylogger --icon=logo.png --add-data="logo.png;." Hkl.py
```

The executable will be created in the `dist` folder.

---

## 📖 Features Explained

### Logging System
- **Real-time Capture**: Keystrokes are captured and displayed instantly
- **Application Context**: Each keystroke is tagged with the active application
- **JSON Storage**: Logs saved to `keylog.json` in JSON format
- **Statistics Tracking**: Application usage saved to `app_stats.json`

### Statistics Dashboard
- **Keys Pressed Counter**: Total number of keystrokes captured
- **Session Time**: How long logging has been active
- **Current Application**: The currently active application
- **Top Applications**: List of applications sorted by keystroke count

### Search & Filter
- **Search by Key**: Find all occurrences of a specific key
- **Search by Application**: Filter logs by application name
- **Real-time Filtering**: Results update as you type

### Export Options
- **Text Format**: Export logs in human-readable text format
- **JSON Format**: Export raw JSON data
- **Custom Location**: Choose where to save exported files

---

## 🛠️ Troubleshooting

### Common Issues

**Q: Hotkey (Ctrl+Shift+E) doesn't work**  
A: Use the backup method - run `EXIT_STEALTH.bat` or create `exit_stealth.trigger` file

**Q: System tray icon not visible**  
A: Click the arrow (^) in the system tray to expand hidden icons

**Q: Build fails with errors**  
A: Make sure all dependencies are installed: `pip install -r requirements.txt`

**Q: Keylogging doesn't work**  
A: Run the application as Administrator (right-click → Run as administrator)

**Q: Application shows as "Unknown"**  
A: This is normal for certain system processes and some applications

### Getting Help

- Check the [Issues](https://github.com/yourusername/Hkeylogger/issues) page
- Review the [Testing Guide](TESTING.md)
- Check [Features Documentation](FEATURES.md)

---

## 📁 Project Structure

```
Hkeylogger/
├── Hkl.py                 # Main application file
├── logo.png              # Application logo/icon
├── build_exe.bat         # Build script for executable
├── Hkeylogger.spec       # PyInstaller specification
├── EXIT_STEALTH.bat      # Helper script to exit stealth mode
├── requirements.txt      # Python dependencies
├── README.md             # This file
├── FEATURES.md           # Detailed features list
├── TESTING.md            # Testing guide
└── .gitignore           # Git ignore rules
```

---

## 📦 Dependencies

- **pynput** (1.7.6) - Keyboard monitoring
- **Pillow** (10.1.0) - Image handling (logo and tray icon)
- **pystray** (0.19.5) - System tray integration
- **tkinter** - GUI framework (included with Python)
- **PyInstaller** (6.3.0) - Executable creation (build only)

---

## 📝 Log Files

### keylog.json
Contains all captured keystrokes in JSON format:
```json
{
  "timestamp": "2024-01-01 12:00:00",
  "key": "h",
  "application": "Notepad"
}
```

### app_stats.json
Contains application usage statistics:
```json
{
  "Notepad": {
    "keys": 150,
    "first_seen": "2024-01-01 12:00:00"
  }
}
```

---

## ⚠️ Disclaimer

<div align="center">

### 🚨 **IMPORTANT - READ BEFORE USE** 🚨

</div>

**This tool is for EDUCATIONAL and LEGITIMATE MONITORING purposes ONLY.**

### Legal Notice
- ⚖️ **Always ensure you have proper authorization** before monitoring any system
- ⚖️ **Unauthorized use of keyloggers may be illegal** in your jurisdiction
- ⚖️ **Use responsibly and ethically**
- ⚖️ **The stealth features are included for educational demonstration only**

### Ethical Use
- ✅ Use only on systems you own or have explicit permission to monitor
- ✅ Inform users if monitoring is taking place (unless for legitimate security purposes)
- ✅ Respect privacy and data protection laws
- ✅ Do not use for malicious purposes

### Educational Purpose
This project is designed to:
- Demonstrate keylogging concepts
- Show GUI development with Python
- Illustrate system integration techniques
- Provide learning material for cybersecurity education

**The authors and contributors are not responsible for misuse of this software.**

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is provided as-is for educational purposes.

---

## 👨‍💻 Author

Created with ❤️ for educational purposes

---

## 🌟 Star History

If you find this project useful, please consider giving it a ⭐ on GitHub!

---

<div align="center">

**Made with Python 🐍**

[⬆ Back to Top](#-hkeylogger---advanced-keylogger-system)

</div>

