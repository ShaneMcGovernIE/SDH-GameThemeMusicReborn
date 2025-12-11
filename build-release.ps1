# Game Theme Music - Release Build Script
# This script automates the process of building a release package for the Decky plugin

param(
    [switch]$SkipDependencies,
    [switch]$Clean
)

# Color functions for output
function Write-Success { param($Message) Write-Host $Message -ForegroundColor Green }
function Write-Info { param($Message) Write-Host $Message -ForegroundColor Cyan }
function Write-Warning { param($Message) Write-Host $Message -ForegroundColor Yellow }
function Write-Error { param($Message) Write-Host $Message -ForegroundColor Red }

# Error handling
$ErrorActionPreference = "Stop"

Write-Info "====================================="
Write-Info "Game Theme Music - Release Builder"
Write-Info "====================================="
Write-Host ""

# Check prerequisites
Write-Info "[1/6] Checking prerequisites..."

# Check Node.js
try {
    $nodeVersion = node --version
    Write-Success "✓ Node.js found: $nodeVersion"
} catch {
    Write-Error "✗ Node.js not found. Please install Node.js 20.x or higher from https://nodejs.org/"
    exit 1
}

# Check pnpm
try {
    $pnpmVersion = pnpm --version
    Write-Success "✓ pnpm found: v$pnpmVersion"
} catch {
    Write-Error "✗ pnpm not found. Installing pnpm..."
    try {
        npm install -g pnpm
        Write-Success "✓ pnpm installed successfully"
    } catch {
        Write-Error "Failed to install pnpm. Please install manually: npm install -g pnpm"
        exit 1
    }
}

Write-Host ""

# Clean previous builds if requested
if ($Clean) {
    Write-Info "[2/6] Cleaning previous builds..."
    if (Test-Path "out") {
        Remove-Item -Recurse -Force "out"
        Write-Success "✓ Cleaned out/ directory"
    }
    if (Test-Path "dist") {
        Remove-Item -Recurse -Force "dist"
        Write-Success "✓ Cleaned dist/ directory"
    }
} else {
    Write-Info "[2/6] Skipping clean (use -Clean to clean previous builds)"
}

Write-Host ""

# Install dependencies
if (-not $SkipDependencies) {
    Write-Info "[3/6] Installing dependencies..."
    try {
        pnpm install
        Write-Success "✓ Dependencies installed successfully"
    } catch {
        Write-Error "✗ Failed to install dependencies"
        exit 1
    }
} else {
    Write-Info "[3/6] Skipping dependency installation (use -SkipDependencies to skip)"
}

Write-Host ""

# Build frontend
Write-Info "[4/6] Building frontend..."
try {
    pnpm run build
    Write-Success "✓ Frontend built successfully"
} catch {
    Write-Error "✗ Failed to build frontend"
    exit 1
}

Write-Host ""

# Download Decky CLI
Write-Info "[5/6] Setting up Decky CLI..."
$cliDir = Join-Path $PSScriptRoot "cli"
$deckyPath = Join-Path $cliDir "decky"

# Check if WSL is available
$wslAvailable = $false
try {
    $null = wsl --version 2>&1
    $wslAvailable = $true
} catch {
    $wslAvailable = $false
}

if (-not $wslAvailable) {
    Write-Error "✗ Decky CLI requires Windows Subsystem for Linux (WSL)"
    Write-Host ""
    Write-Info "Windows does not have a native Decky CLI binary."
    Write-Info "Please install WSL to continue:"
    Write-Host "  1. Run: wsl --install" -ForegroundColor White
    Write-Host "  2. Restart your computer" -ForegroundColor White
    Write-Host "  3. Run this script again" -ForegroundColor White
    Write-Host ""
    Write-Info "Alternative: Use GitHub Actions to build automatically"
    Write-Host "  git tag v1.x.x && git push origin v1.x.x" -ForegroundColor White
    exit 1
}

if (-not (Test-Path $cliDir)) {
    New-Item -ItemType Directory -Path $cliDir | Out-Null
}

if (-not (Test-Path $deckyPath)) {
    Write-Info "Downloading Decky CLI (Linux binary for WSL)..."
    $deckyUrl = "https://github.com/SteamDeckHomebrew/cli/releases/latest/download/decky-linux-x86_64"
    try {
        Invoke-WebRequest -Uri $deckyUrl -OutFile $deckyPath
        Write-Success "✓ Decky CLI downloaded successfully"
    } catch {
        Write-Error "✗ Failed to download Decky CLI from $deckyUrl"
        exit 1
    }
} else {
    Write-Success "✓ Decky CLI already exists"
}

Write-Host ""

# Build plugin package
Write-Info "[6/6] Building plugin package..."
try {
    # Convert Windows path to WSL path
    $wslPath = wsl wslpath -u $deckyPath
    $wslProjectPath = wsl wslpath -u $PSScriptRoot

    # Make the binary executable and run it
    wsl chmod +x $wslPath
    wsl $wslPath plugin build $wslProjectPath
    Write-Success "✓ Plugin package built successfully"
} catch {
    Write-Error "✗ Failed to build plugin package"
    Write-Info "Error details: $_"
    exit 1
}

# Unzip the package for inspection
$outDir = Join-Path $PSScriptRoot "out"
$zipFile = Join-Path $outDir "Game Theme Music.zip"
$extractDir = Join-Path $outDir "Game Theme Music"

if (Test-Path $zipFile) {
    Write-Info "Extracting plugin package..."
    if (Test-Path $extractDir) {
        Remove-Item -Recurse -Force $extractDir
    }
    Expand-Archive -Path $zipFile -DestinationPath $extractDir
    Write-Success "✓ Plugin extracted to: $extractDir"
}

Write-Host ""
Write-Success "====================================="
Write-Success "Build completed successfully!"
Write-Success "====================================="
Write-Host ""
Write-Info "Release package location:"
Write-Host "  ZIP: $zipFile" -ForegroundColor White
Write-Host "  Extracted: $extractDir" -ForegroundColor White
Write-Host ""
Write-Info "You can now:"
Write-Host "  1. Test the plugin by copying the contents to your Steam Deck" -ForegroundColor White
Write-Host "  2. Create a GitHub release by tagging: git tag v1.x.x && git push origin v1.x.x" -ForegroundColor White
Write-Host ""
