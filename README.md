# Game Theme Music Reborn 🎵

[![Crowdin](https://badges.crowdin.net/sdh-gamethememusic/localized.svg)](https://crowdin.com/project/sdh-gamethememusic) [![Chat](https://img.shields.io/badge/chat-on%20discord-7289da.svg)](https://deckbrew.xyz/discord)

> **This is an improved fork** of the original [Game Theme Music](https://github.com/moraroy/SDH-GameThemeMusic) plugin. The original version had limited YouTube search capabilities that were excluding many legitimate game soundtracks. This fork addresses those limitations with configurable search parameters and better error handling.

Play theme songs on your game pages with improved search results and customization. Compatible with the [AudioLoader](https://github.com/EMERALD0874/SDH-AudioLoader) plugin (AudioLoader version >= 1.5.0).

![Game Theme Music](./assets/screenshot.jpg)

---

## 🎯 What's Improved in This Fork

### **Better YouTube Search Results**
- **Configurable Duration Filter** - Set max video length (default: 60 min) or disable it entirely
- **More Search Results** - Fetch 10-100 results instead of just 10
- **Extended Soundtracks Support** - No longer limited to 20-minute videos
- **Better Error Logging** - Detailed debugging for troubleshooting

### **Technical Improvements**
- Fixed audio format handling (removed forced webm conversion)
- Enhanced error handling with stderr capture
- Configurable search parameters via settings UI
- Improved logging for yt-dlp operations

---

## 📖 How It Works

This plugin automatically finds and plays game theme music based on the game's name. An internet connection is required. It supports both Steam and non-Steam games.

The song that plays can be customized via the game's context menu:

![Customization via context menu](./assets/screenshot2.jpg)

---

## ⚙️ Configuration

When using **YtDlp mode** (recommended), you'll have access to:

- **Search Result Limit** (10-100) - Control how many videos to fetch from YouTube
- **Max Duration** (0-120 minutes) - Set maximum video length (0 = unlimited)
- **Download Audio** - Cache music locally for offline playback
- **Volume Control** - Adjust playback volume

Settings are accessible through the Decky Loader plugin settings panel.

---

## 🚀 Installation

### Decky Loader

This plugin requires [Decky Loader](https://github.com/SteamDeckHomebrew/decky-loader).

**Manual Installation:**
1. Download the latest release
2. Place in your Decky plugin directory
3. Restart Decky Loader

---

## 🌍 Localization

[![Crowdin](https://badges.crowdin.net/sdh-gamethememusic/localized.svg)](https://crowdin.com/project/sdh-gamethememusic)

Localization is available via [Crowdin](https://crowdin.com/project/sdh-gamethememusic). Help with translations is always appreciated!

<details>
<summary>Supported Languages (click to expand)</summary>

- 🇧🇬 Bulgarian - by Dremski
- 🇨🇳 Chinese Simplified - by CanaanLv and syqinzhenting
- 🇹🇼 Chinese Traditional - by david082321
- 🇨🇿 Czech - by spenat
- 🇩🇰 Danish
- 🇳🇱 Dutch
- 🇫🇮 Finnish - by Kolmio6793
- 🇫🇷 French - by ElliotFontaine and Nerd
- 🇩🇪 German - by DarkSide1305 and FL0W
- 🇬🇷 Greek
- 🇭🇺 Hungarian
- 🇮🇹 Italian - by MaRod92 and Diguardiag
- 🇯🇵 Japanese - by unnon
- 🇰🇷 Korean - by 성민
- 🇳🇴 Norwegian
- 🇵🇱 Polish - by GMP672
- 🇵🇹 Portuguese - by DiegoPagotto
- 🇷🇴 Romanian
- 🇷🇺 Russian - by LostHikking
- 🇪🇸 Spanish - by OuterWinnie, martamunozsoler and amolo
- 🇸🇪 Swedish - by Roenlond
- 🇹🇭 Thai
- 🇹🇷 Turkish - by Reyazeit
- 🇺🇦 Ukrainian - by awesomedude06 and sophiebaran23
- 🇻🇳 Vietnamese

</details>

---

## 🔗 Links

- **Original Plugin**: [moraroy/SDH-GameThemeMusic](https://github.com/moraroy/SDH-GameThemeMusic)
- **Discord**: [Steam Deck Homebrew](https://deckbrew.xyz/discord)
- **Crowdin**: [Help Translate](https://crowdin.com/project/sdh-gamethememusic)

---

## 💝 Support

Support the original creator:
- **Ko-fi**: [moraroy](https://ko-fi.com/moraroy)

Check out other plugins:
- [ProtonDB Badges ❤️](https://github.com/OMGDuke/protondb-decky)

---

## 📜 Credits

- **Original Plugin**: Created by [moraroy](https://github.com/moraroy)
- **Fork Improvements**: Enhanced search and configurability
- **Translations**: Thanks to all the contributors on Crowdin
- **Community**: Steam Deck Homebrew Discord

---

## 📄 License

This project maintains the same license as the original Game Theme Music plugin.
