# Building a Release

This guide explains how to compile a release package for the Game Theme Music Decky plugin.

## Prerequisites

- **Node.js** 20.x or higher ([Download](https://nodejs.org/))
- **pnpm** version 9 (can be installed via `npm install -g pnpm`)

## Quick Start (Windows)

Use the provided PowerShell script:

```powershell
.\build-release.ps1
```

### Script Options

- **Clean build**: `.\build-release.ps1 -Clean` - Removes previous builds before building
- **Skip dependencies**: `.\build-release.ps1 -SkipDependencies` - Skips `pnpm install` step

## Manual Build Process

### 1. Install Dependencies

```bash
pnpm install
```

### 2. Build the Frontend

```bash
pnpm run build
```

This compiles the TypeScript/React code using Rollup (configured in `rollup.config.js`).

### 3. Package with Decky CLI

#### Windows:
```powershell
# Download Decky CLI
mkdir cli
Invoke-WebRequest -Uri "https://github.com/SteamDeckHomebrew/cli/releases/latest/download/decky-windows-x86_64.exe" -OutFile "cli/decky.exe"

# Build plugin package
.\cli\decky.exe plugin build .
```

#### Linux/macOS:
```bash
# Download Decky CLI
mkdir -p cli
curl -L -o cli/decky "https://github.com/SteamDeckHomebrew/cli/releases/latest/download/decky-linux-x86_64"
chmod +x cli/decky

# Build plugin package
./cli/decky plugin build .
```

### 4. Output

The build process creates:
- `out/Game Theme Music.zip` - The plugin package ready for installation

## Automated GitHub Releases

The project includes automated release workflows via GitHub Actions (`.github/workflows/build.yml`).

### Creating a Release

1. **Tag your version:**
   ```bash
   git tag v1.7.12
   git push origin v1.7.12
   ```

2. **GitHub Actions will automatically:**
   - Install dependencies
   - Build the frontend
   - Package the plugin with Decky CLI
   - Create a GitHub release with `.zip` and `.tar.gz` artifacts

### Manual Workflow Trigger

You can also trigger the build workflow manually from the GitHub Actions tab without creating a tag.

## Build Output Structure

After a successful build, you'll find:

```
out/
└── Game Theme Music.zip
    ├── plugin.json          # Plugin metadata
    ├── main.py              # Backend Python code
    ├── dist/                # Compiled frontend
    │   └── index.js
    └── bin/                 # Remote binaries (yt-dlp)
```

## Troubleshooting

### "pnpm not found"
```bash
npm install -g pnpm
```

### "Node version too old"
Download and install Node.js 20.x or higher from [nodejs.org](https://nodejs.org/)

### "Decky CLI fails"
Ensure you're downloading the correct binary for your platform:
- Windows: `decky-windows-x86_64.exe`
- Linux: `decky-linux-x86_64`
- macOS: `decky-darwin-x86_64`

### Build fails with permission errors
On Linux/macOS, ensure the Decky CLI is executable:
```bash
chmod +x cli/decky
```

## Development Build

For development with auto-rebuild on file changes:

```bash
pnpm run watch
```

This runs Rollup in watch mode, automatically rebuilding when source files change.
