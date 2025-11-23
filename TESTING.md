# Testing Guide

## Quick Test Checklist

### Basic Functionality
1. **Start Application**
   - [ ] Run `python Hkl.py` or `Hkeylogger.exe`
   - [ ] Window opens with dark theme
   - [ ] Logo displays correctly
   - [ ] All buttons are visible

2. **Logging**
   - [ ] Click "START LOGGING"
   - [ ] Type some keys - they appear instantly in log display
   - [ ] Check that application name appears with each keystroke
   - [ ] Click "STOP LOGGING"
   - [ ] Verify keys are saved to `keylog.json`

3. **Statistics**
   - [ ] Keys pressed counter updates
   - [ ] Session time updates
   - [ ] Current application label shows active app
   - [ ] Application statistics panel shows app usage

4. **Log Management**
   - [ ] Click "SEARCH LOGS" - search dialog opens
   - [ ] Search by key - results filter correctly
   - [ ] Search by application - results filter correctly
   - [ ] Click "EXPORT LOGS" - file dialog opens
   - [ ] Export works and file is readable
   - [ ] Click "CLEAR LOGS" - confirmation appears
   - [ ] Clear works and logs are deleted

5. **Stealth Mode**
   - [ ] Click "STEALTH MODE"
   - [ ] Window hides
   - [ ] Tray icon appears (check system tray)
   - [ ] Press Ctrl+Shift+E - window restores
   - [ ] OR right-click tray icon - menu appears
   - [ ] OR run EXIT_STEALTH.bat - window restores
   - [ ] OR create exit_stealth.trigger file - window restores

6. **Startup Integration**
   - [ ] Click "STARTUP"
   - [ ] Confirm addition to startup
   - [ ] Check Windows startup registry
   - [ ] Click again to remove from startup

## Expected Behavior

### Logging
- Keystrokes appear instantly (no delay)
- Each keystroke shows: `[timestamp] [application] key`
- Special keys show as: `[ENTER]`, `[TAB]`, `[BACKSPACE]`, etc.
- Application names are truncated if too long

### Statistics
- Keys pressed: Increments with each keystroke
- Session time: Updates every second
- Current app: Updates when switching applications
- App stats: Shows top 10 applications by keystroke count

### Stealth Mode
- Window disappears completely
- Tray icon is visible (may need to expand system tray)
- All exit methods work
- Window restores with all data intact

## Known Limitations

1. **Hotkey**: May not work if another app uses Ctrl+Shift+E
   - Solution: Use file-based exit method

2. **Tray Icon**: May be hidden in system tray
   - Solution: Click arrow to expand system tray area

3. **Permissions**: May need admin rights for system-wide logging
   - Solution: Run as administrator

4. **Application Detection**: Some apps may show as "Unknown"
   - This is normal for certain system processes

