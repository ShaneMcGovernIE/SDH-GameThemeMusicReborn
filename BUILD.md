# Building a Release

This guide explains how to compile a release package for the Game Theme Music Decky plugin.

## Prerequisites

- **Node.js** 20.x or higher ([Download](https://nodejs.org/))
- **pnpm** version 9 (can be installed via `npm install -g pnpm`)

## Quick Start (Windows)

**Note:** Windows requires WSL (Windows Subsystem for Linux) as there is no native Windows binary for Decky CLI.

Install WSL if you haven't already:
```powershell
wsl --install
```

Then use the provided PowerShell script:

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

#### Windows (requires WSL):
```powershell
# Download Decky CLI (Linux binary for WSL)
mkdir cli
Invoke-WebRequest -Uri "https://github.com/SteamDeckHomebrew/cli/releases/latest/download/decky-linux-x86_64" -OutFile "cli/decky"

# Build plugin package using WSL
wsl chmod +x cli/decky
wsl ./cli/decky plugin build .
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
- Windows: Requires WSL to run `decky-linux-x86_64` (no native Windows binary available)
- Linux: `decky-linux-x86_64` or `decky-linux-aarch64` (for ARM64)
- macOS: `decky-macOS-x86_64` or `decky-macOS-aarch64` (for Apple Silicon)

### "WSL not found" (Windows)
Install Windows Subsystem for Linux:
```powershell
wsl --install
```
Then restart your computer and run the build script again.

### Build fails with permission errors
On Linux/macOS/WSL, ensure the Decky CLI is executable:
```bash
chmod +x cli/decky
```

## Development Build

For development with auto-rebuild on file changes:

```bash
pnpm run watch
```

This runs Rollup in watch mode, automatically rebuilding when source files change.
